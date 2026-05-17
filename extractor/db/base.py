from abc import ABC, abstractmethod


class BaseDBExtractor(ABC):

    @abstractmethod
    def connect(self):
        pass

    @abstractmethod
    def detect_version(self):
        pass

    @abstractmethod
    def detect_prefix(self):
        pass

    @abstractmethod
    def dump_database(self):
        pass