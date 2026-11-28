from strictdoc.core.project_config import ProjectConfig


def create_config() -> ProjectConfig:
    return ProjectConfig(
        project_title="<PROJECT>",
        exclude_doc_paths=["designs/*", "AGENTS.md"],
    )
