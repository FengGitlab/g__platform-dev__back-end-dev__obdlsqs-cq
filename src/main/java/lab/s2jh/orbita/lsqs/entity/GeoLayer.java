package lab.s2jh.orbita.lsqs.entity;

import com.fasterxml.jackson.annotation.JsonView;
import lab.s2jh.core.web.json.JsonViews;
import lombok.Getter;
import lombok.Setter;
import org.springframework.data.geo.Point;

import java.io.Serializable;

@Getter
@Setter
public class GeoLayer implements Serializable {

    private static final long serialVersionUID = -4313926972963016786L;

    /**
     * 工作空间
     */
    @JsonView(JsonViews.Public.class)
    private String workspace;

    /**
     * 图层名
     */
    @JsonView(JsonViews.Public.class)
    private String layerName;

    /**
     * 坐标系
     */
    @JsonView(JsonViews.Public.class)
    private String srs;

    /**
     * 文件类型
     */
    @JsonView(JsonViews.Public.class)
    private FileTypeEnum fileType;

    /**
     * 中心点
     */
    @JsonView(JsonViews.Public.class)
    private Point center = new Point(0, 0);

    public GeoLayer(String workspace, String layerName, String srs, Point center, FileTypeEnum fileType) {
        this.workspace = workspace;
        this.layerName = layerName;
        this.srs = srs;
        this.center = center;
        this.fileType = fileType;
    }

    public GeoLayer() {
    }

    public enum FileTypeEnum {
        TIF,
        SHP
    }

}
