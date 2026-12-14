Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA074606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fqw/MlPr
Received: by kanga.kvack.org (Postfix)
	id AF3B36B05E1; Sun, 13 Dec 2026 22:04:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA4106B05E3; Sun, 13 Dec 2026 22:04:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 991F46B05E4; Sun, 13 Dec 2026 22:04:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D75526B05E1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:04:57 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 687D54023C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
X-FDA: 85541096634.03.7845C92
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf07.hostedemail.com (Postfix) with ESMTP id AE4DC40014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:55 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Fqw/MlPr";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 31lwfawsKCG0dZfcLgaLYOLRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--souravpanda.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=31lwfawsKCG0dZfcLgaLYOLRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217495;
	b=GuQfdcI3hcApfYM5kOC+itpREDwyaAWfgJCaA0UOr8Vs/L8g5ctMhefonzcA75pK50Dnu5
	an4+PECqtxkbFq0TvxOK+s6ufAMUhBMBTNf2e6s+CR9ShcfArd9en/mOliTnS3Cama0de9
	rqX02Qtdc1QbMT7KftBvRKD3wqBmrbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
	b=3E+lPZbPs+ZWE4Lk6AMbYYDcMtYnLwOy3wIFoM03gMyCXsG5jVp3ABKWV+Xg8/GFmdFeOl
	WNen96H/fnoP3kIZgSJQaEWO5i4lECJnGKPExnanM2YiqXNy3P8Q2ugiWmRyUrb8AyMzOd
	L3ru7zXvZC3Gt3j1fa0e3dOh74nZi8c=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Fqw/MlPr";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 31lwfawsKCG0dZfcLgaLYOLRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--souravpanda.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=31lwfawsKCG0dZfcLgaLYOLRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--souravpanda.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71be386bb06so6487335eaf.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217495; x=1797822295; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
        b=Fqw/MlPrBnDVJbYxYWyGId2r05vTtgdNPDXyYrf4vlFWOl/JcWg2xLVnJrG7+1Wz5z
         B4wcLgIIq9vMLXud/PJuyTaO3bgniCq/CfKntY+3A15sl9XlXntcsTmtFIQS1QEHZem8
         i6vJ/Z/jCyXmtZYS61Xrbe9qAwYvGtF/bIkQrG+lT8MH7+uesLYCyzKo4ByE9UI7q7r/
         wXU9h7ojnDDjOz1VYtpeqnxqN7+d1hKubXlSDap+AJDJDSmBHUCUqXixdmYBJELzbues
         7w+cXLmlXc+76xHTxO3IyTwURaEFeo5ReYxhiGdJ0S+PONE1jnuLrZWfKUliq7iLQxy8
         cYwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217495; x=1797822295;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
        b=YoneIY5k5FGD7aev5ziUpepVE9TJdeTl2eAfIpRDUdLBc1YtKYV/LpI++3JdwgcuDI
         NevtGPbajZsvUDtIhqMiVAM418Qz2BzQejkHMaMwbWaAGFNodUAk5C8BnCRyWbNSc8NG
         e5/mEGez1AciSc+2FbPVr8o7zUgX2HmgfrG87VTrCp2I4EzhS3aMBNUk0MUwnNVmUlag
         5IDIrjb/Iwglz30KIjtMOhIIsrXoMGMz6fePDl9cWRzeYKdfLXFUeyNbAsp0LStsbTvw
         27/Z/IrPizqvid+lcD4jRKwFushEZEEasse2fKLRZ9OmCj0qnRJxNXhZv+A0xtYTi1dd
         4sMw==
X-Forwarded-Encrypted: i=1; AL+hErG7q6rY+/DyDHXoy2qF8+bTEx64P/NWrWccQBqo+uxXiD78QJ/AXqETNNtIagdjwP4HWUU2oFvyhg==@kvack.org
X-Gm-Message-State: APuU4Z+XmrAckmS8THt9weCZa1H6aS1LR3X5xdRXXTG57NgSBv38qGp+
	9PIdH7N8DjoOS9i87979v+9nHAozQnqPa4p6Nx8KTh0eFD/8x2v1mXNE/leSAZI/XKf+Xn9d4hz
	WIfuqr3UcSYV20rFzxR5dXXWSIA==
X-Received: from jafm23-n2.prod.google.com ([2002:a05:6638:8c57:20b0:620:1989:fc1c])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1690:b0:71c:2198:c586 with SMTP id 006d021491bc7-71c5fb50e44mr5530372eaf.27.1797217494063;
 Sun, 13 Dec 2026 19:04:54 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:44 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-4-souravpanda@google.com>
Subject: [PATCH 3/7] virtio_pmem: factor request submission out of virtio_pmem_flush()
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AE4DC40014
X-Stat-Signature: jmfgep9j5s7981r9mfokbkq1ccn1pxdn
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797217495-171885
X-HE-Meta: U2FsdGVkX180NG9VQZEQGy1WtxeCUzvqWbpx1/tyrCkJ35aY3KYhdclz1tV1mi1ghnV/yhzb+RaX7fkV3vO+5GxeoUPk6bciWya7B3BR7ZB66HnrQG43lIq9qLFcoxAcRv/pr+UIts2ZcDfvkSCC0gTqtfshgpvePJw97/hfr1jUhvGkBFKusKxgXIXwgXj6VXEpVxvCvgWYcmelf1LIRXoC51hlVJB6yKAFayGC26QjFf2/vEh+avLYoPu36FWWYNYZx5mgTlc2xd9gfPI0ceT1rgBtJhmgqAufvY8sozGX/gr4GpGtVPsNIIARpZSF/aPXmCkDm0oq/6rR/3EbYlft2YGr6Fxmv7LI2dLLvfh/pTsseBTaFEpOMv3KOC8tsK94I+Up10dvzXWBdkqchKj9rdUfpaA4n2VeZD4eoRtVv1ucRtyTauJAEWNDNBINpqKjCj4unjjovTl8aw58VXdxcHYPSN7yrciRZHRJHK7JDIBa01oJPQzwwAecNPr5txkVttTncN9hKEybRo/CTQhs1UTM1ruVWlECHGqu4c46ONoNSvh9xJQAJj58bT4QLmJBp6kDQ//ZrbMrmkvexv8Q86v4uK76jWnwNQY7nWV1eyt+g7ZE4FkSZVWW0VJ1nXsQbqhtMChCA9/oSml2iNvMQrpAm3ldl3Fs6EEYRqZQQTcgytCNLK1iF8N1X3LpcwCWlMu4ncW0Xh6irC7dM2RkOBWkRBVbipBE79cfDnUvZC4XFOP3HwVdLd4PYEGU4egXxfVZGkpVpLBECiXMC8efI7zVDzzrSfxXJtHz7vSAEr36LBkIF59M75sIu/CX3eA59+D/KfbWfyzAf0kDDw3Otx4UvVFOHE3mK9bI3MloKQ9EDedR3NobQUP9Y4eKoqwFmBUeVeDXiTE5Mrss+RRaEa6+wymWPI//UBBwuxGJNqBCx2RcnXa6gHUSVVmlEzifRTmuoGVby3klZAj
 vQ4MIsZv
 UZUdlWcQqMwdI3WV6Hz6/ZYJIqtRsAdVJtRREZ37vMGUM+OntyzTPWFKIWe7QlEnpCna+nQd5tx33VtuN1ZlV+PIBYFCsO/swh/OPPBktmLiYRzo8oJDYDrVF9RNvTHfcLdClbMjFGCnl2zb8/y567kq8QRVkXIYKBKWr69TUBsGItVrLEr7RYr77dQTScV7YBygmHnMr8wFhT3IFvNXD3RxIyXt7kJizR8C0N58Lu15Pb9unsc5jhzZI3XQhy/TmppWMUrvLkzi78zgSp69NVmflMo8dhBYUTWQ4hbXgdiPXhCHQWzHRyt7gO0LpHX5ydlb8p3CGNKQO2CC+vxjsbMAVk+xNEqZR1HXnMvb9g8O1RrComYJlKV70U2z6AclSbOJEjXSBPZp5oa8BlQkYTeAnxypKsfY76oLlZ+iLpPCXZiDEGhuW9XaSrr6U58/x+7fIR7MfjR7BupLFPEXkiO0pSbbPby+2k1C6DW6EoXf4HxttW5Mu6aP/PFeHl30RLZgxMYt4rfwBja3jKTVjuZEQMlGUqPQNPwLUP9AHtTgD11voDfaW7DKRnwwMEDyUwJBPul9Gm/NsWmVo4kbZEx+/XydTBeTRYuACmkpNvA+Iq4Ou1PwvARMxdohlka+ylLwpNYPwg0+JC27lPTP4bdHuJmGUbaak42eIjlEMqQn/2JNcFfnwTzCNFD2yz71hMb03TRM9ma9QtIkYffcDzU0tKUuOXp/3o4rbOWMUxcXQBq8c+dEU7Wr4uSBIiFmT4i9VLgzhq1okxg6owXXmeDiXhMl+esuUBq+7vI4EBErvhwtvXezCeWI82uULVT6sA9XITWY4dMlTCXVs/mBstFRLmajMvqzV/5NH9Rxs5uu5LDMiC53Bkb9b8tBwqYLQKNrr0YRIpZLwm1RbbK4EcPeanVK/BcyZAsW7QEZ3IjDenL8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_pmem_flush() allocates a flush request, queues it, waits for the
host and returns the status.  Everything after the allocation is the
same for any request, so move it to virtio_pmem_submit(), which takes
the request buffer and its length from the caller.

No functional change intended.  A second request type is added in the
next patch.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd_virtio.c   | 74 +++++++++++++++++++++++-------------
 drivers/nvdimm/virtio_pmem.h |  2 +-
 2 files changed, 48 insertions(+), 28 deletions(-)

diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
index 3b8be79a20a0f..b99679611f5c8 100644
--- a/drivers/nvdimm/nd_virtio.c
+++ b/drivers/nvdimm/nd_virtio.c
@@ -138,16 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 }
 EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
 
- /* The request submission function */
-static int virtio_pmem_flush(struct nd_region *nd_region)
+/*
+ * Submit one request buffer to the device and wait for the host to complete
+ * it.  Takes ownership of @req_data and drops the caller's kref before
+ * returning.  On a 0 return, @status holds the host wire status.
+ */
+static int virtio_pmem_submit(struct virtio_pmem *vpmem,
+			      struct virtio_pmem_request *req_data,
+			      void *req, size_t req_len, u32 *status)
 {
-	struct virtio_device *vdev = nd_region->provider_data;
-	struct virtio_pmem *vpmem  = vdev->priv;
-	struct virtio_pmem_request *req_data;
+	struct virtio_device *vdev = vpmem->vdev;
 	struct scatterlist *sgs[2], sg, ret;
 	unsigned long flags;
 	int err, err1;
 
+	kref_init(&req_data->kref);
+
 	guard(mutex)(&vpmem->flush_lock);
 
 	/*
@@ -156,23 +162,20 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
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
@@ -245,15 +248,39 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 		wait_event(req_data->host_acked,
 			   virtio_pmem_req_done(req_data) ||
 			   READ_ONCE(vpmem->broken));
-		if (virtio_pmem_req_done(req_data))
-			err = le32_to_cpu(req_data->resp.ret);
-		else
+		if (virtio_pmem_req_done(req_data)) {
+			*status = le32_to_cpu(req_data->resp.ret);
+			err = 0;
+		} else {
 			err = -EIO;
+		}
 	}
 
+out_put:
 	kref_put(&req_data->kref, virtio_pmem_req_release);
 	return err;
-};
+}
+
+/* The flush request submission function */
+static int virtio_pmem_flush(struct nd_region *nd_region)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem  = vdev->priv;
+	struct virtio_pmem_request *req_data;
+	u32 status;
+	int err;
+
+	req_data = kmalloc_obj(*req_data, GFP_NOIO);
+	if (!req_data)
+		return -ENOMEM;
+
+	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
+	err = virtio_pmem_submit(vpmem, req_data, &req_data->req,
+				 sizeof(req_data->req), &status);
+	if (err)
+		return err;
+	return status ? -EIO : 0;
+}
 
 static void virtio_pmem_flush_work(struct work_struct *work)
 {
@@ -262,8 +289,6 @@ static void virtio_pmem_flush_work(struct work_struct *work)
 
 	flush = container_of(work, struct virtio_pmem_flush_work, work);
 	err = virtio_pmem_flush(flush->nd_region);
-	if (err > 0)
-		err = -EIO;
 	if (err)
 		flush->bio->bi_status = errno_to_blk_status(err);
 	bio_endio(flush->bio);
@@ -277,7 +302,6 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 	struct virtio_pmem *vpmem = vdev->priv;
 	struct virtio_pmem_flush_work *flush;
 	unsigned long flags;
-	int err;
 
 	if (bio && bio->bi_iter.bi_sector != -1) {
 		flush = kmalloc_obj(*flush, GFP_NOIO);
@@ -299,11 +323,7 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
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
diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
index 0b90777d7658b..81082a4a215b3 100644
--- a/drivers/nvdimm/virtio_pmem.h
+++ b/drivers/nvdimm/virtio_pmem.h
@@ -43,7 +43,7 @@ struct virtio_pmem {
 	/* Virtio pmem request queue */
 	struct virtqueue *req_vq;
 
-	/* Serialize flush requests to the device. */
+	/* Serialize requests to the device. */
 	struct mutex flush_lock;
 
 	/* Complete asynchronous FUA flushes outside the submit path. */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


