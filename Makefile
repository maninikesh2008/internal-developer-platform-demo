.RECIPEPREFIX := >
.PHONY: test lint validate deploy rollback cleanup

test:
>python -c "import yaml; yaml.safe_load(open('backstage/catalog/components.yaml')); print('catalog ok')"

lint:
>python -c "import yaml; yaml.safe_load(open('backstage/app-config.yaml')); print('config ok')"

validate:
>python -c "import yaml; yaml.safe_load(open('backstage/catalog/components.yaml')); print('catalog valid')"

deploy:
>docker compose up -d

rollback:
>docker compose down

cleanup:
>docker compose down -v
