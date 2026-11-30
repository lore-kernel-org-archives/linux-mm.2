Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87B20606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YnYjkfFP
Received: by kanga.kvack.org (Postfix)
	id B69A06B05B2; Sun, 29 Nov 2026 20:24:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B198C6B05B4; Sun, 29 Nov 2026 20:24:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A07E16B05B5; Sun, 29 Nov 2026 20:24:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 460E36B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:24:01 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5E3981C424C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:01 +0000 (UTC)
X-FDA: 85490039082.10.9CB78AD
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by imf02.hostedemail.com (Postfix) with ESMTP id 935008000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:23:59 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YnYjkfFP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of 3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796001839;
	b=fkzhBfUEzjBY/oY58jYm2bEWKBPiDgdzzsdadK6qkdmqqIcUfngrC9KdSYLmltL00tzlfD
	j94JfXRVggch1c4MdXcYsf1hTGcht4yN0H/1yv+Hjfi+IBMTko8jDw3OtG0HOqoRVwsEN8
	mADLIezXTgKptZpqrYvvdiTdqI+yZpk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796001839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LWTQIqLD4sU5/aYkjxYXyA87GFcOwMs7EvYpzenhvhY=;
	b=lvMn33R2Ew9iUrx2ZfVBUmfepprx6NuVk7xnVc5Beq+8HlYHVaabK7+az/OnApmO1t0uwc
	ndORRXZ6TeZzzueEwCmL2kxc8/Nt5TIUqx0WO339z5ju23RinoRXf23o4AFREejb9V+PFe
	G9XlXzFs7J1e7JJku/EXjOfw9txctdE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YnYjkfFP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of 3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so50530695ad.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001838; x=1796606638; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LWTQIqLD4sU5/aYkjxYXyA87GFcOwMs7EvYpzenhvhY=;
        b=YnYjkfFPkjS+Y6tvqsqgMIwlI6ZPaOrSzqLXqP2ZJjDxdCJIj9lW5jyUvY+otzLqR9
         Rz+H6lxpzscu0Ed9Tn2K3498W7wWXt0KuHkPTORrcfKMKxtw2HEcyvmE1Irco8na46sg
         hoc5aSpT0rXhFla35f3SOheHgdzbZuCxwEY/0ATrYouL/R5G1Dt5pmWoFodcpM3kcvOW
         4XNkPW6aPJcwjip7HLQ0t6yNKVsLgOz/P05GeULxuhfnyvbw+J7rrmyIBl/88mXJ9j+z
         ISx5xfCYRmlbzc8QkWejHcoVAQbMoVa0mvpaXGPxb+VkhgtYL46MElXmdeo82bWxn2Ds
         QvPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001838; x=1796606638;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWTQIqLD4sU5/aYkjxYXyA87GFcOwMs7EvYpzenhvhY=;
        b=virvPKWoIbMn0D9ASi+fLcZICka3t2FhLVrYWzYXsZgtGPQ0ZjtyvghQvup7kTaKaF
         kV6jMHErlsHk0r56bHvTqUyrBIYYsuxVYQltK7RzeGwE+DCKM99yl7zYbhO8CO+6d/Mr
         2REGY3qeS2Sxs56PhrgAmLZk5VYK2bj6juDyDtWTtnUlwj0vZNNYuQJwEUiKYrQ1p0fL
         Jd0g7qcWLimoeDuiIjyEu1reHSB/A2ETh2mfQ5iwOIE2J5gDLAU1XpMEImpbjJ+Jd5ba
         hERyLjMTvY9PRiHYsNV2RAO3QEC9h6qemqrwW87zuQciFifL6eOBJwdwUyGSW1NSLtgT
         4X6w==
X-Forwarded-Encrypted: i=1; AL+hErExo6VYoOSfVCRIZONXGX+S8pFR8KosgGD9nMDd8Ce2bTX6iRioV0TLfg6yZVtlXjXpZuFxvE4IFA==@kvack.org
X-Gm-Message-State: APuU4Z/oNj/p3CDmM8NHhO4wjjwc+MuhECAQoRgFMpB8r8v1TyFetTJL
	oB7xqTnI3HLcddgHOTRaC9DC0cJ0NJxBN0uTSHPsxH2t/On5uBcSP3P7CNO8NW4CIJFe1DeSuvJ
	e5ONP0FMhv0+7jwI96joUKPMtUA==
X-Received: from plho3.prod.google.com ([2002:a17:903:23c3:b0:2f0:3f10:25fd])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:fc84:b0:2f0:3c38:914f with SMTP id d9443c01a7336-2f03f2363aemr314352305ad.45.1796001838034;
 Sun, 29 Nov 2026 17:23:58 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:51 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-3-souravpanda@google.com>
Subject: [RFC PATCH 2/5] virtio_pmem: add VIRTIO_PMEM_F_DISCARD and region
 discard hook
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: jmwuywauopjpmsb784jgsxkgy61549dj
X-Rspamd-Queue-Id: 935008000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796001839-447669
X-HE-Meta: U2FsdGVkX1/Bad9j+gnfH/6MXmW4/TtCdTrAY4HErPEce6KiR2P6jzzRQyrDJgf9H9IJCnybLuaJUDJBN31HzHg3MlWFAQeixxYJYSky+lWCyDv212gbiBpX11mJIxTixDn0o4dzyOtHfiGtO4liarAyypdLCyMMdzmYLVlH0iLdDyVQk/60U8r3BjyJ/1B21ZxJbpPFQIZKtVHvtdcyOS4JYQZYeDyB21U2noWLProQ0q1bPhS9qWGHY01XvwgOhdDJ2F+o6jQ2/QuQ70/SkLAj9SGwKHmcn0gJdN+p1icenS9Qz7iMGQXa2Y2lTICwmyWkdsl1mdEqRdILB7KWSBY0r0od8P+6UVij8MHr1RFjJOtTfTPCN64WYoPfW0z4N/HrpXotirluZ1BoPJlHeKrvfK7EFNYCHgKe9IKfqlH8vND9j9vlTFyo1gV0iw2PdNvxxBKPKRisH7rxBOnT3I6LEhqJKKm5B3q8GBkmeD6OMH+NTF1v/UUhKbR4QJoz/SkFWXq0DZXqSDcZs+5sIq6xrCbRcoRNBiRVr7XEtiZ3i4hPvwor+92chNVcRmpDtHM7nUqtk/s3RFU7rYZCmPwZMe2mI68Hgnh1pqDVZbt4k2bFN/qSZtnodbnjdsKjWRXJqW2sS57SmJ9iNP4jjw8lvlVxkAr+Xu4L4zw6nc8rtGXekW+Y3r9ucBOzwV/Co5eRzoWv5k4VLJZ/WPbJN+50rPhR1ioK1mO1EvsgEYQJKiKrWyFOEPKnEWRyuVKxLaFWntQ5fvHhTbP5vtWEKGsi0Fo+5MoQriMbH9W7bWMDlBCIQsJd4f74MOqtF7yL/6JQRtP3kfXd9tGPaoiTRlEa0dklY1R/8U+7uBrOk3R2ax1Ex41KQZcahrPonMm0ngelTgJgYYkkfoYauzlMeqA+vB/rbHX1qZb+qvDkq4ALb2xeGFtXXygC3nXQVtGnm5f8+1uqR2cST0DYjsi
 o4MihrFc
 P8qVbmWJr0zxXAUmMtmbXTvaf+xDMe/3bg6i1VYbMqRFfA4RixXruGaBSv7KhhssFq74ubiCNRsVlyWH+A08qYf3JKSDva9ReG3tCFZid718nbUeR66NinN8Zq58fDE1CipB9Ag5Ebch6LXoU47g01+M3QefVY4KnjbdmBMgM5TxKwb6pu2Kk9ISF27bf9SHnr/8xJMq2rU/S/8VUpY0KcTZY9bRMEminy8fOE7YwApP+rTWSVHyQShopquQrPUwLyvCBRYs053OGiZkyFkrgYbMfiP6L7mSSO9dhL6LiS9cQdBFYOv85a7h2lbfcEywrSYKXa9szQmqxFo1mi3XO+iqWR5el6WnPr/ycj9GSLF0Hvh9SWsYf/R4wIrTEx1Oh12iiiMUTtdyh9+exsaXrvcqCuz7ruxS3x6PC4dnhh1kW64NETW4MlWZVAlKrrxXGyYARAKX9nXxp7ML7dSmd8vQEoQ0PTWML8aPEsCDfXG6fp9fkWbrqc7MxMnQrUYQtnFSmiwHWHsdL+B1JEDcrZbie36w0WXq8a6kQbn+SH+N85zXQrZSM9yWjrt74eFJut9UZk0syUABK6/tMyKfBX4zyE5RW+LY4Q8eatBr4wzcHm2lcqB+Um8EIooa5C6sssmMXP5L3QVp3233FMEZwd9pXw2EXJYtwe9ARPw0nfYoE7vLBjjqSEzpnUMu5D0njoyODc8C7IjZARZBFo8yGcR4G/b9t29wBVmvH7SvPmdq7ULszf6V5HEjaMUW4FiZlNsmsWLn9RDV2TD7Tgp0UuBUZg2NEHIsDj9aBKr9zHnLIwiOK88qm0x5Pv8PK1N1Im9G8Zp9Pfmd1V1UHXO1ZpgK+D/4TpbUQc5rbce50C4CihWrLaWYxRKUWxc5T1OE4YLx3qqU6kP59Hv3P/pd1p8CCa6yS27KHTarGxAfXSOfsv24aZbesjOEmQtaVPTzIz3gzR2/7S94TcpcUzW5dREf1o0pT
 g/RTzjLz
 SEDxJSpSMhA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A virtio-pmem guest can ask the host to flush the region, but it cannot
tell the host that part of the region is no longer needed.  The host has
to preserve every page the guest ever touched for as long as the device
exists.

Add a discard request, negotiated with a new feature bit
VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
discard_granularity, the alignment in bytes that offsets and lengths
must respect, and max_discard_extents, the number of extents it accepts
per request.  A request carries a count followed by {offset, len}
extents relative to the start of the region.  The device validates every
extent before it releases anything and completes the request once all
of them are released, after which the guest reads zeroes from those
ranges.  The status word, so far only zero or non-zero, gets named
values so the device can tell an invalid request from an I/O error.

The driver does not trust the advertised values.  A granularity that is
not a power of two or is smaller than PAGE_SIZE, or an extent count of
zero, turns the feature off, both when features are validated and when
the config is read again in probe.  A status the driver does not know is
treated as -EIO.

Flush and discard now share one submission path, virtio_pmem_submit(),
and remain serialized by flush_lock.  A call with more ranges than the
device accepts is split into several requests, so a failure part way
through leaves the earlier requests applied.

So that device-dax does not need to know about virtio, the request is
exposed as an optional ->discard() callback and a granularity on the
nd_region, reached through nvdimm_discard() and
nvdimm_discard_granularity().  Device-dax starts using them in a later
patch, and pmem.c could use the same hook for REQ_OP_DISCARD.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd.h              |   3 +
 drivers/nvdimm/nd_virtio.c       | 170 ++++++++++++++++++++++++++-----
 drivers/nvdimm/region_devs.c     |  61 +++++++++++
 drivers/nvdimm/virtio_pmem.c     |  44 ++++++++
 drivers/nvdimm/virtio_pmem.h     |  10 +-
 include/linux/libnvdimm.h        |  20 ++++
 include/uapi/linux/virtio_pmem.h |  49 ++++++++-
 7 files changed, 330 insertions(+), 27 deletions(-)

diff --git a/drivers/nvdimm/nd.h b/drivers/nvdimm/nd.h
index ed69dea5b75fd..8547b27f3f8d4 100644
--- a/drivers/nvdimm/nd.h
+++ b/drivers/nvdimm/nd.h
@@ -421,6 +421,9 @@ struct nd_region {
 	struct nd_interleave_set *nd_set;
 	struct nd_lane *lane;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 	struct nd_mapping mapping[] __counted_by(ndr_mappings);
 };
 
diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
index 3b8be79a20a0f..3b4b58f913032 100644
--- a/drivers/nvdimm/nd_virtio.c
+++ b/drivers/nvdimm/nd_virtio.c
@@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_request *req)
 
 static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
 {
-	req->resp.ret = cpu_to_le32(1);
+	req->resp.ret = cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
 	virtio_pmem_signal_done(req);
 }
 
@@ -138,16 +138,38 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 }
 EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
 
- /* The request submission function */
-static int virtio_pmem_flush(struct nd_region *nd_region)
+/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
+static int virtio_pmem_resp_to_errno(u32 ret)
 {
-	struct virtio_device *vdev = nd_region->provider_data;
-	struct virtio_pmem *vpmem  = vdev->priv;
-	struct virtio_pmem_request *req_data;
+	switch (ret) {
+	case VIRTIO_PMEM_RESP_TYPE_OK:
+		return 0;
+	case VIRTIO_PMEM_RESP_TYPE_EINVAL:
+		return -EINVAL;
+	case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
+		return -EOPNOTSUPP;
+	case VIRTIO_PMEM_RESP_TYPE_EIO:
+	default:
+		return -EIO;
+	}
+}
+
+/*
+ * Submit one request buffer to the device and wait for the host to complete
+ * it.  Takes ownership of @req_data and drops the caller's kref before
+ * returning.
+ */
+static int virtio_pmem_submit(struct virtio_pmem *vpmem,
+			      struct virtio_pmem_request *req_data,
+			      void *req, size_t req_len)
+{
+	struct virtio_device *vdev = vpmem->vdev;
 	struct scatterlist *sgs[2], sg, ret;
 	unsigned long flags;
 	int err, err1;
 
+	kref_init(&req_data->kref);
+
 	guard(mutex)(&vpmem->flush_lock);
 
 	/*
@@ -156,23 +178,21 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 	 */
 	if (vdev->config->get_status(vdev) & VIRTIO_CONFIG_S_NEEDS_RESET) {
 		dev_info(&vdev->dev, "virtio pmem device needs a reset\n");
-		return -EIO;
+		err = -EIO;
+		goto out_put;
 	}
 
-	if (READ_ONCE(vpmem->broken))
-		return -EIO;
-
-	req_data = kmalloc_obj(*req_data, GFP_NOIO);
-	if (!req_data)
-		return -ENOMEM;
+	if (READ_ONCE(vpmem->broken)) {
+		err = -EIO;
+		goto out_put;
+	}
 
-	kref_init(&req_data->kref);
+	req_data->resp.ret = cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
 	WRITE_ONCE(req_data->done, false);
 	init_waitqueue_head(&req_data->host_acked);
 	init_waitqueue_head(&req_data->wq_buf);
 	INIT_LIST_HEAD(&req_data->list);
-	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
-	sg_init_one(&sg, &req_data->req, sizeof(req_data->req));
+	sg_init_one(&sg, req, req_len);
 	sgs[0] = &sg;
 	sg_init_one(&ret, &req_data->resp.ret, sizeof(req_data->resp));
 	sgs[1] = &ret;
@@ -246,15 +266,122 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 			   virtio_pmem_req_done(req_data) ||
 			   READ_ONCE(vpmem->broken));
 		if (virtio_pmem_req_done(req_data))
-			err = le32_to_cpu(req_data->resp.ret);
+			err = virtio_pmem_resp_to_errno(le32_to_cpu(req_data->resp.ret));
 		else
 			err = -EIO;
 	}
 
+out_put:
 	kref_put(&req_data->kref, virtio_pmem_req_release);
 	return err;
+}
+
+/* The flush request submission function */
+static int virtio_pmem_flush(struct nd_region *nd_region)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem  = vdev->priv;
+	struct virtio_pmem_request *req_data;
+
+	req_data = kmalloc_obj(*req_data, GFP_NOIO);
+	if (!req_data)
+		return -ENOMEM;
+
+	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
+	return virtio_pmem_submit(vpmem, req_data, &req_data->req,
+				  sizeof(req_data->req));
+}
+
+struct virtio_pmem_discard_request {
+	struct virtio_pmem_request base;
+	struct virtio_pmem_discard_req dreq;
 };
 
+/* virtio_pmem_req_release() frees the allocation through &base */
+static_assert(offsetof(struct virtio_pmem_discard_request, base) == 0);
+
+/**
+ * virtio_pmem_discard - ask the host to drop the backing store of ranges
+ * @nd_region: region created by virtio_pmem_probe()
+ * @ranges: physical address ranges (inclusive end) inside the region
+ * @nr: number of ranges, 1..ND_DISCARD_MAX_RANGES
+ *
+ * Only installed as nd_region->discard when VIRTIO_PMEM_F_DISCARD was
+ * negotiated.  Every range must be aligned to vpmem->discard_granularity.
+ * Ranges are pre-validated and submitted in chunks of up to
+ * vpmem->max_discard_extents.  The host releases the backing store of all
+ * extents (or none, on a validation failure) before completing each request;
+ * subsequent reads return zeroes.
+ */
+int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
+			unsigned int nr)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem  = vdev->priv;
+	struct virtio_pmem_discard_request *vreq;
+	unsigned int i, off;
+	u64 region_end;
+	int err = 0;
+
+	if (!virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD))
+		return -EOPNOTSUPP;
+	if (!nr || nr > ND_DISCARD_MAX_RANGES || !vpmem->size ||
+	    !vpmem->discard_granularity || !vpmem->max_discard_extents)
+		return -EINVAL;
+	region_end = vpmem->start + vpmem->size - 1;
+	if (region_end < vpmem->start)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		u64 len;
+
+		if (ranges[i].start > ranges[i].end)
+			return -EINVAL;
+		len = range_len(&ranges[i]);
+		if (ranges[i].start < vpmem->start || !len ||
+		    ranges[i].end > region_end ||
+		    !IS_ALIGNED(ranges[i].start - vpmem->start,
+				vpmem->discard_granularity) ||
+		    !IS_ALIGNED(len, vpmem->discard_granularity))
+			return -EINVAL;
+	}
+
+	for (off = 0; off < nr; ) {
+		unsigned int chunk = min_t(unsigned int, nr - off,
+					   vpmem->max_discard_extents);
+		size_t req_len = struct_size(&vreq->dreq, extents, chunk);
+
+		vreq = kzalloc(struct_size(vreq, dreq.extents, chunk),
+			       GFP_NOIO);
+		if (!vreq)
+			return -ENOMEM;
+
+		vreq->dreq.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISCARD);
+		vreq->dreq.flags = 0;
+		vreq->dreq.count = cpu_to_le16(chunk);
+		for (i = 0; i < chunk; i++) {
+			vreq->dreq.extents[i].offset =
+				cpu_to_le64(ranges[off + i].start -
+					    vpmem->start);
+			vreq->dreq.extents[i].len =
+				cpu_to_le64(range_len(&ranges[off + i]));
+		}
+
+		err = virtio_pmem_submit(vpmem, &vreq->base, &vreq->dreq,
+					 req_len);
+		if (err) {
+			dev_warn_ratelimited(&vdev->dev,
+					     "discard of %u extent(s) from %#llx failed: %d\n",
+					     chunk,
+					     ranges[off].start - vpmem->start,
+					     err);
+			return err;
+		}
+		off += chunk;
+	}
+	return 0;
+}
+EXPORT_SYMBOL_GPL(virtio_pmem_discard);
+
 static void virtio_pmem_flush_work(struct work_struct *work)
 {
 	struct virtio_pmem_flush_work *flush;
@@ -262,8 +389,6 @@ static void virtio_pmem_flush_work(struct work_struct *work)
 
 	flush = container_of(work, struct virtio_pmem_flush_work, work);
 	err = virtio_pmem_flush(flush->nd_region);
-	if (err > 0)
-		err = -EIO;
 	if (err)
 		flush->bio->bi_status = errno_to_blk_status(err);
 	bio_endio(flush->bio);
@@ -277,7 +402,6 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 	struct virtio_pmem *vpmem = vdev->priv;
 	struct virtio_pmem_flush_work *flush;
 	unsigned long flags;
-	int err;
 
 	if (bio && bio->bi_iter.bi_sector != -1) {
 		flush = kmalloc_obj(*flush, GFP_NOIO);
@@ -299,11 +423,7 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 		return NVDIMM_FLUSH_ASYNC;
 	}
 
-	err = virtio_pmem_flush(nd_region);
-	if (err > 0)
-		return -EIO;
-
-	return err;
+	return virtio_pmem_flush(nd_region);
 };
 EXPORT_SYMBOL_GPL(async_pmem_flush);
 MODULE_DESCRIPTION("Virtio Persistent Memory Driver");
diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
index 09842ca681107..25ff8489313f9 100644
--- a/drivers/nvdimm/region_devs.c
+++ b/drivers/nvdimm/region_devs.c
@@ -1045,6 +1045,11 @@ static struct nd_region *nd_region_create(struct nvdimm_bus *nvdimm_bus,
 		nd_region->flush = ndr_desc->flush;
 	else
 		nd_region->flush = NULL;
+	if (ndr_desc->discard &&
+	    nvdimm_discard_granularity_valid(ndr_desc->discard_granularity)) {
+		nd_region->discard = ndr_desc->discard;
+		nd_region->discard_granularity = ndr_desc->discard_granularity;
+	}
 
 	device_initialize(dev);
 	lockdep_set_class(&dev->mutex, &nvdimm_region_key);
@@ -1173,6 +1178,62 @@ int nvdimm_has_flush(struct nd_region *nd_region)
 }
 EXPORT_SYMBOL_GPL(nvdimm_has_flush);
 
+/**
+ * nvdimm_discard_granularity - return the discard alignment granularity in bytes
+ * @nd_region: pmem region
+ *
+ * Returns a power-of-2 byte granularity (>= PAGE_SIZE) if the region provider
+ * supports discarding physical ranges, or 0 if unsupported.
+ */
+u64 nvdimm_discard_granularity(struct nd_region *nd_region)
+{
+	if (!nd_region->discard)
+		return 0;
+	return nd_region->discard_granularity;
+}
+EXPORT_SYMBOL_GPL(nvdimm_discard_granularity);
+
+/**
+ * nvdimm_discard - return the backing store of physical ranges to the provider
+ * @nd_region: pmem region
+ * @ranges: physical address ranges (inclusive end), each inside the region
+ * @nr: number of ranges, 1..ND_DISCARD_MAX_RANGES
+ *
+ * Returns 0 on success, -EOPNOTSUPP when the provider has no discard
+ * capability, -EINVAL for ranges outside the region or unaligned to
+ * nd_region->discard_granularity.
+ */
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr)
+{
+	u64 gran = nd_region->discard_granularity;
+	unsigned int i;
+	u64 region_end;
+
+	if (!nd_region->discard || !gran)
+		return -EOPNOTSUPP;
+	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
+		return -EINVAL;
+	region_end = nd_region->ndr_start + nd_region->ndr_size - 1;
+	if (region_end < nd_region->ndr_start)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		u64 len;
+
+		if (ranges[i].start > ranges[i].end)
+			return -EINVAL;
+		len = range_len(&ranges[i]);
+		if (ranges[i].start < nd_region->ndr_start || !len ||
+		    ranges[i].end > region_end ||
+		    !IS_ALIGNED(ranges[i].start - nd_region->ndr_start, gran) ||
+		    !IS_ALIGNED(len, gran))
+			return -EINVAL;
+	}
+
+	return nd_region->discard(nd_region, ranges, nr);
+}
+EXPORT_SYMBOL_GPL(nvdimm_discard);
+
 int nvdimm_has_cache(struct nd_region *nd_region)
 {
 	return is_nd_pmem(&nd_region->dev) &&
diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 3e06ff34c4afc..7a97c963b7df2 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -56,6 +56,24 @@ static int virtio_pmem_validate(struct virtio_device *vdev)
 				VIRTIO_PMEM_SHMEM_REGION_ID);
 		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
 	}
+	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD)) {
+		u64 granularity = 0;
+		u32 max_extents = 0;
+
+		if (vdev->config->get) {
+			virtio_cread_le(vdev, struct virtio_pmem_config,
+					discard_granularity, &granularity);
+			virtio_cread_le(vdev, struct virtio_pmem_config,
+					max_discard_extents, &max_extents);
+		}
+		if (!nvdimm_discard_granularity_valid(granularity) ||
+		    !max_extents) {
+			dev_notice(&vdev->dev,
+				   "invalid discard config (granularity=%llu, max_extents=%u), disabling discard\n",
+				   granularity, max_extents);
+			__virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
+		}
+	}
 	return 0;
 }
 
@@ -133,6 +151,31 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	}
 
 	ndr_desc.flush = async_pmem_flush;
+	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD)) {
+		u32 max_extents;
+
+		virtio_cread_le(vdev, struct virtio_pmem_config,
+				discard_granularity,
+				&vpmem->discard_granularity);
+		virtio_cread_le(vdev, struct virtio_pmem_config,
+				max_discard_extents, &max_extents);
+		vpmem->max_discard_extents =
+			min_t(u32, max_extents, VIRTIO_PMEM_DISCARD_MAX_EXTENTS);
+		/* The config was validated earlier but is re-read here */
+		if (nvdimm_discard_granularity_valid(vpmem->discard_granularity) &&
+		    vpmem->max_discard_extents) {
+			ndr_desc.discard = virtio_pmem_discard;
+			ndr_desc.discard_granularity =
+				vpmem->discard_granularity;
+			dev_info(&vdev->dev,
+				 "discard supported (granularity=%llu, max_extents=%u)\n",
+				 vpmem->discard_granularity,
+				 vpmem->max_discard_extents);
+		} else {
+			dev_notice(&vdev->dev,
+				   "discard config changed after validation, disabling discard\n");
+		}
+	}
 	ndr_desc.provider_data = vdev;
 	set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
 	set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
@@ -219,6 +262,7 @@ static int virtio_pmem_restore(struct virtio_device *vdev)
 
 static unsigned int features[] = {
 	VIRTIO_PMEM_F_SHMEM_REGION,
+	VIRTIO_PMEM_F_DISCARD,
 };
 
 static struct virtio_driver virtio_pmem_driver = {
diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
index 0b90777d7658b..51fc0fa4b0651 100644
--- a/drivers/nvdimm/virtio_pmem.h
+++ b/drivers/nvdimm/virtio_pmem.h
@@ -43,7 +43,7 @@ struct virtio_pmem {
 	/* Virtio pmem request queue */
 	struct virtqueue *req_vq;
 
-	/* Serialize flush requests to the device. */
+	/* Serialize requests to the device. */
 	struct mutex flush_lock;
 
 	/* Complete asynchronous FUA flushes outside the submit path. */
@@ -68,10 +68,18 @@ struct virtio_pmem {
 	/* Memory region information */
 	__u64 start;
 	__u64 size;
+
+	/* Discard parameters negotiated via VIRTIO_PMEM_F_DISCARD */
+	u64 discard_granularity;
+	u32 max_discard_extents;
 };
 
+#define VIRTIO_PMEM_DISCARD_MAX_EXTENTS	ND_DISCARD_MAX_RANGES
+
 void virtio_pmem_host_ack(struct virtqueue *vq);
 void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
 void virtio_pmem_drain(struct virtio_pmem *vpmem);
 int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
+int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
+			unsigned int nr);
 #endif
diff --git a/include/linux/libnvdimm.h b/include/linux/libnvdimm.h
index d929d83abf3be..9214e395a07de 100644
--- a/include/linux/libnvdimm.h
+++ b/include/linux/libnvdimm.h
@@ -124,6 +124,7 @@ struct nd_mapping_desc {
 };
 
 struct bio;
+struct range;
 struct resource;
 struct nd_region;
 
@@ -149,6 +150,15 @@ struct nd_region_desc {
 	int memregion;
 	struct device_node *of_node;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	/*
+	 * Optional: return the backing store of @nr physical ranges to the
+	 * provider (e.g. a virtio-pmem host punches holes in the backing
+	 * file).  Subsequent reads of the ranges return zeroes.
+	 * @discard_granularity must be a power-of-2 byte alignment >= PAGE_SIZE.
+	 */
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 };
 
 struct device;
@@ -310,6 +320,16 @@ u64 nd_fletcher64(void *addr, size_t len, bool le);
 int nvdimm_flush(struct nd_region *nd_region, struct bio *bio);
 int generic_nvdimm_flush(struct nd_region *nd_region);
 int nvdimm_has_flush(struct nd_region *nd_region);
+/* Maximum number of ranges accepted by one nvdimm_discard() call */
+#define ND_DISCARD_MAX_RANGES 64
+static inline bool nvdimm_discard_granularity_valid(u64 gran)
+{
+	return gran >= PAGE_SIZE && gran <= S64_MAX && !(gran & (gran - 1));
+}
+
+u64 nvdimm_discard_granularity(struct nd_region *nd_region);
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr);
 int nvdimm_has_cache(struct nd_region *nd_region);
 int nvdimm_in_overwrite(struct nvdimm *nvdimm);
 bool is_nvdimm_sync(struct nd_region *nd_region);
diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virtio_pmem.h
index ede4f3564977d..2698f7a7410a2 100644
--- a/include/uapi/linux/virtio_pmem.h
+++ b/include/uapi/linux/virtio_pmem.h
@@ -17,6 +17,11 @@
 /* Feature bits */
 /* guest physical address range will be indicated as shared memory region 0 */
 #define VIRTIO_PMEM_F_SHMEM_REGION 0
+/*
+ * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the host
+ * to release the backing store of ranges of the pmem region.
+ */
+#define VIRTIO_PMEM_F_DISCARD 1
 
 /* shmid of the shared memory region corresponding to the pmem */
 #define VIRTIO_PMEM_SHMEM_REGION_ID 0
@@ -24,12 +29,29 @@
 struct virtio_pmem_config {
 	__le64 start;
 	__le64 size;
+	/*
+	 * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
+	 * @discard_granularity: power-of-2 byte alignment (>= PAGE_SIZE) for
+	 *   discard extent offsets and lengths.
+	 * @max_discard_extents: maximum number of extents per discard request,
+	 *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
+	 */
+	__le64 discard_granularity;
+	__le32 max_discard_extents;
+	__le32 reserved;
 };
 
 #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
+#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
+
+/* Host return status (struct virtio_pmem_resp.ret) */
+#define VIRTIO_PMEM_RESP_TYPE_OK	0
+#define VIRTIO_PMEM_RESP_TYPE_EIO	1
+#define VIRTIO_PMEM_RESP_TYPE_EINVAL	2
+#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP	3
 
 struct virtio_pmem_resp {
-	/* Host return status corresponding to flush request */
+	/* Host return status corresponding to the request */
 	__le32 ret;
 };
 
@@ -38,4 +60,29 @@ struct virtio_pmem_req {
 	__le32 type;
 };
 
+struct virtio_pmem_discard_extent {
+	/* byte offset relative to the start of the pmem region */
+	__le64 offset;
+	/* number of bytes, non-zero */
+	__le64 len;
+};
+
+/*
+ * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
+ * multiples of virtio_pmem_config.discard_granularity, and @count must be
+ * in 1..virtio_pmem_config.max_discard_extents.  The device validates every
+ * extent before releasing any backing store (e.g. fallocate(FALLOC_FL_PUNCH_HOLE)
+ * on the host file) and only completes the request once all extents have
+ * been released; subsequent guest reads of the ranges return zeroes.
+ */
+struct virtio_pmem_discard_req {
+	/* VIRTIO_PMEM_REQ_TYPE_DISCARD */
+	__le32 type;
+	/* reserved, must be zero */
+	__le16 flags;
+	/* number of valid entries in @extents */
+	__le16 count;
+	struct virtio_pmem_discard_extent extents[];
+};
+
 #endif
-- 
2.56.1.839.g22a8290db9-goog


