-- N'y touche pas : ces deux macros remplacent ref() et source() de dbt (leçons 4.3 et 4.4).
--
-- Avec le microbatch, --empty ou --sample, dbt remplace chaque ref() et source() par une sous-requête, et
-- dbt-postgres lui ajoute un alias. Si le modèle écrit lui aussi un alias (« from {{ ref('x') }} t »), cela fait
-- deux alias de suite : erreur de syntaxe. PostgreSQL accepte une sous-requête sans alias depuis sa version 16 :
-- ces macros demandent à dbt de ne pas en ajouter.
-- Défaut connu de dbt Labs : https://github.com/dbt-labs/dbt/issues/16527

{% macro ref() %}
    {% do return(builtins.ref(*varargs, **kwargs).incorporate(require_alias=False)) %}
{% endmacro %}

{% macro source() %}
    {% do return(builtins.source(*varargs, **kwargs).incorporate(require_alias=False)) %}
{% endmacro %}
