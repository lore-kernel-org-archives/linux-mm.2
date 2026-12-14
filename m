Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6966B606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMpLTXQK
Received: by kanga.kvack.org (Postfix)
	id 463FA6B05E5; Sun, 13 Dec 2026 22:05:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4136B6B05E6; Sun, 13 Dec 2026 22:05:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DB6C6B05E8; Sun, 13 Dec 2026 22:05:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F2C5C6B05E5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:04:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 77E59C0239
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:59 +0000 (UTC)
X-FDA: 85541096718.09.3BB9D51
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf04.hostedemail.com (Postfix) with ESMTP id B152240008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gMpLTXQK;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 311wfawsKCG4eagdMhbMZPMSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--souravpanda.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=311wfawsKCG4eagdMhbMZPMSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217497;
	b=zFFHFNGIQ3kziqecEwYYpJ0D/lAfvkf7sCUkhTdjJmp3ixNhPBZUMmlGORDSYok/QBoDQu
	yHYqKkTRUM+7jm4b4LqOsEorpk7aSiea909TQYoLJqlA+LT8Eku0+mu0mItQfD6pQXj3ue
	joBqv6ai7LktAFCKcLa2YhMivLtfJXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nOgoDnWS0MuYL/gPPqiIEOpfqPzT11+pS+mtPa67KyE=;
	b=vzsnyFPzxea4atFCmWkjnjAaXOg+PpobktkArcnOQEKKzDqyn7pfcqVTkJwDQ88TxfXUlK
	hdaejDA1UJVCRjXwIxAUgkKIQkp0BzEQLIxrTvmEn33ZqQggpKYw7rFj2s8juPjf6jz45F
	3lZhPqWCyiOlLSa/SIlMG8TPq3ffK60=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gMpLTXQK;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 311wfawsKCG4eagdMhbMZPMSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--souravpanda.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=311wfawsKCG4eagdMhbMZPMSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--souravpanda.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57489477aabso3605673b6e.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217496; x=1797822296; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOgoDnWS0MuYL/gPPqiIEOpfqPzT11+pS+mtPa67KyE=;
        b=gMpLTXQKtWsTPcbU9+unZpxtcSMj9702ecQqKBS0ucQ/TBHb+1E9LZteSjKd8tY/ta
         t3jefh5sk7J00mWwlvjYU0cGhQxExgk/ilaHXCpIjl5tYEpdjbq7Dr8oCnDLQiUWtHCP
         rrFYGvB2PO+merst6zCAsGhd0z3ofjs5KOC4exk8BTlgf8f/d8WLEdW0kSM1ybCS835g
         3RoU9/8pJP94nwY56LMFniiY7C3sFqnCJP108FMQwo+1M98wynTGg8cQSTyQiQ3QAdHj
         vrN4WXdI0qXZgygz40LMApX+YlmiC65jWGA2pah+OPeNA6J4BJszSNeZRQt31cmBZj/K
         wWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217496; x=1797822296;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOgoDnWS0MuYL/gPPqiIEOpfqPzT11+pS+mtPa67KyE=;
        b=aNiA/CiNFiO8IIBUAlD70iR8ziEtxJ3+pzUB2QSiFhXlzokCWeHSG8EzeAUMAleAwM
         ale2Fay/pAc+TJSvVCHJYdyUaF+PkdyG6P303zATJ2n3aWRAE6pDuCiliKyVkHmmEwTr
         YcTfw2tmmvKuqzqVALN6B90heFKdQ00OoIOBDSJTKmIseKngXS1ANiF25Z/li7/fWMX2
         cbfM+qUu0GoBpvhbKlwlYK8fJLlQU5R04rbsPQZe+ZgUnirtZhVaJYteQXJ5G1CGPA/L
         4xKSLj8xGL9GTDGMWOyFK6c6mwHNVd5nblPLr2gvmC4f6hKJT9lUtILI9dzbe3rfvMBX
         ZjcA==
X-Forwarded-Encrypted: i=1; AL+hErEXeQUZ6OUCcoMe65GH+kGJ1v2ABGd2OUF1A4KjfS67+M09ikvCDtMDsztFRzFD84rHsqs8NR1S8w==@kvack.org
X-Gm-Message-State: APuU4Z/CYnWPw0SlMjCt6kWC+jcIuhOCoZhPyZLGFVCYpO8Ua5XCQhKQ
	8EUMs+hW6Rl4bIhXkD2cWKzhNMqpRf6rMy8UMScLkNRZT37/m/2oHP0b+jCPX7kHsCYAHs1yvb7
	AhActlE4vzpPuvBcDyWRpaqDbxw==
X-Received: from jabkc9.prod.google.com ([2002:a05:6638:a509:b0:601:e61d:c88c])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81e:b0:71a:e1a9:4b74 with SMTP id 006d021491bc7-71c6250a296mr5071792eaf.72.1797217495488;
 Sun, 13 Dec 2026 19:04:55 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:45 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-5-souravpanda@google.com>
Subject: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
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
X-Stat-Signature: udma87x7b456jzckog3778hci3mdm33t
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B152240008
X-HE-Tag: 1797217497-115593
X-HE-Meta: U2FsdGVkX19AiyElR5OdScf9kWBU+X4mHZmD5oE8aTQDywte1xBltZK549kmyKgwK1Y7HPXG/JeZliTJduolPgpn0HDLzOCoF7lf0HhMHHYwcMSRfNHJMKI0GB2M7LlhSVOsIg5C3kJWhFAaTvPQCRrDE7+R9APApRJdPBQ3lH0ToiX04kQb2elrx5pmc5s2w5Bkq20BLehGG3kfjc6NXk2h5bd0aCayHOk/lyyyY46Y+QUdxOs//jgETKwjH3oLp8KGflSmJ0a3QxAHSpzXopE2OHUAHB6/JM4w50wpbcxRVQlGBP5ynwGBBjCQ0Vwv+S3BSQPQMUrsAM4VLqq+tOZHbO7AZSGTf1K/U+yorU8tKAK2IMxC3Ur0OVA0vllE/wNSal985YPGcE8Qt+FWD15S0mc4eU01nIN4RGOsdHodVCwsI241zNzBtlI7ysY3AgVaynVYtbtKNswzGYDDR6S1u16nVDjqu62wY6Hi5Hu1ZdQKJoFwXSqZAjBVM9QUPIINsD1leY5I7XTlnntk+JM9G9NoP0iEJkU+2LlhBG3aC/vKu1P7de6jySmMn3oxbqct8jdM8oyyZgwjYzjI6kNI1Do5igDusRNq9qNiClZ4TDK0IZV0CwAyx6P3nipx0cVnnhkyTlhBd8owPCreMaQX6snPVADPWZG1n6VUCjUlNd2trL4PxmDSoxECjYQt5DYwyvRKfT8td2BjBULISZ8VT9DIV3easBZNV9cYQlftnn9Bp3S+Ga5B4k4ZD6tVowA7ssH9S1ic90QE2ni8CXe4x6OPjs6zMKVDSXjrlhE0FEzy2PCiHGevi5CX9C70FAXXgM9muR6doM8soZ5gjkcReN8xCg0IfX7kd9WZIJY5Bw10h3PZnkT/2PYoRUFgLGxn16eMDj4efVbF154ABzFsnuxCBS+xfxDa6Wuw+H9G/QUvEN2lcZVdS+GPSn9iOAK7dVvB9QxPWCIVkfE
 8ixRxgu2
 zkK7A/3AHyT+tR9GXwMyqa1asQ3sSUKZg3B1OH4O6NPsNwAMzANEwTofgtDotYf7+YISAtoZbnWBNwhvVBodH2Z+9tWEOjSgG5cUun59I92BlFR1OJt7Lg5dESnIxYkahG6Y01S96tMkiTpCZVlEa/GjZ5rFoVuIlrVjPN8ZuEIB84kVx4pQsSzT46hZxBa8fGkS+gfOUfaVPa73LjATANh5xAy9YmfWwIilF+b3fp57GhL7K79cW13hUqPpmikux7+rE4ZrAOmKHOCMb+BvhnBHW6aW9h1fwAaqFx1QK7fZ9QPGuoDJp+O1iz1H/b2VOuWdQ6W4Y3oauELXchmx6Dtuo0ot+uoqg3TUWTCf/bW4cUxMsOFttu/AxH532+8u57YdvEoX8prP4LdffTx1jZ3u74bpVdW8yk/oawWb/AHYUE2dJMdklrk0ULus+QvwlXT+CyvNIlYOzxDKCD7mjD/3P4yauz53mfmYZP4WamIQBi6D4UfOlNaWffE45qCkJKAIgOGVPNje9xd5ibINnm3rydvGRFFS8GscqwRsLoY8e/m7T9hFVcUsDw5Ds8NZp+WRVi8PXp1ugAjltVlmgJUbK7lJ7b1SC8BSEg/NT70MgK5/zFMFZqUgdHjQaFLEfqCfKnBTUEKDdjByDqFOZ8drng5P7PYhEg1ZbAqMDB8mTPOIsiGAD+RhZ92IlAj7aYkesN4WnaH7s+Jtf38iiFl8MtMLuzqdAH58G6s9FCdQGXkXuE3mjG7FIItmcfKuXFnqr7OLJy7WJV/6ohak89yjoOA7mYFvkZa+h4IocdOAeXMPElcqmSFHIbMc10Fx1FWuZs/He/nr6XI0cepGuoWzgAL1FGMsEA6z+deXmrBoWg1nDBV1zvBiqwt/tU56fTBjUj735FERcVxAl6sSl2yvXj0Vj1uVl4Gc0eUrMWzpo/NI=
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
the config is read again in probe.  A discard status the driver does not
know is treated as -EIO.  Flush is unchanged and still turns any non-zero
status into -EIO.

Discard requests go through virtio_pmem_submit() like flushes and are
serialized with them by flush_lock.  A call with more ranges than the
device accepts is split into several requests, so a failure part way
through leaves the earlier requests applied.

The request is installed as the discard operation of the nd_region, so
device-dax can use it in a later patch without knowing about virtio.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
 drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
 drivers/nvdimm/virtio_pmem.h     |  5 ++
 include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-
 4 files changed, 163 insertions(+), 3 deletions(-)

diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
index b99679611f5c8..1b13d68f2ca0c 100644
--- a/drivers/nvdimm/nd_virtio.c
+++ b/drivers/nvdimm/nd_virtio.c
@@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_request *req)
 
 static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
 {
-	req->resp.ret = cpu_to_le32(1);
+	req->resp.ret = cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
 	virtio_pmem_signal_done(req);
 }
 
@@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 	while ((req_data = virtqueue_get_buf(vq, &len)) != NULL) {
 		virtio_pmem_clear_inflight(vpmem, req_data);
 		virtio_pmem_wake_one_waiter(vpmem);
-		if (READ_ONCE(vpmem->broken))
+		if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->resp))
 			virtio_pmem_complete_err(req_data);
 		else
 			virtio_pmem_signal_done(req_data);
@@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 }
 EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
 
+/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
+static int virtio_pmem_resp_to_errno(u32 ret)
+{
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
 /*
  * Submit one request buffer to the device and wait for the host to complete
  * it.  Takes ownership of @req_data and drops the caller's kref before
@@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 	return status ? -EIO : 0;
 }
 
+struct virtio_pmem_discard_request {
+	struct virtio_pmem_request base;
+	struct virtio_pmem_discard_req dreq;
+};
+
+/* virtio_pmem_req_release() frees the allocation through &base */
+static_assert(offsetof(struct virtio_pmem_discard_request, base) == 0);
+
+/**
+ * virtio_pmem_discard - ask the host to release the backing of ranges
+ * @nd_region: region created by virtio_pmem_probe()
+ * @ranges: physical address ranges (inclusive end), validated by
+ *          nvdimm_discard()
+ * @nr: number of ranges
+ *
+ * Sends the ranges in requests of at most vpmem->max_discard_extents
+ * extents.  The host releases all extents of a request, or none if it
+ * rejects one, before completing it; the ranges then read back as zeroes.
+ * A failure leaves the requests sent before it applied.
+ *
+ * Return: 0 on success, -ENOMEM, or the error reported by the host.
+ */
+int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
+			unsigned int nr)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem = vdev->priv;
+	struct virtio_pmem_discard_request *vreq;
+	unsigned int i, chunk;
+	u32 status;
+	int err;
+
+	for (; nr; ranges += chunk, nr -= chunk) {
+		chunk = min(nr, vpmem->max_discard_extents);
+		vreq = kzalloc(struct_size(vreq, dreq.extents, chunk),
+			       GFP_NOIO);
+		if (!vreq)
+			return -ENOMEM;
+
+		vreq->dreq.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISCARD);
+		vreq->dreq.count = cpu_to_le16(chunk);
+		for (i = 0; i < chunk; i++) {
+			vreq->dreq.extents[i].offset =
+				cpu_to_le64(ranges[i].start - vpmem->start);
+			vreq->dreq.extents[i].len =
+				cpu_to_le64(range_len(&ranges[i]));
+		}
+
+		err = virtio_pmem_submit(vpmem, &vreq->base, &vreq->dreq,
+					 struct_size(&vreq->dreq, extents,
+						     chunk), &status);
+		if (err)
+			return err;
+		err = virtio_pmem_resp_to_errno(status);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+EXPORT_SYMBOL_GPL(virtio_pmem_discard);
+
 static void virtio_pmem_flush_work(struct work_struct *work)
 {
 	struct virtio_pmem_flush_work *flush;
diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 3e06ff34c4afc..f654c4b0af283 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *vpmem)
 	vpmem->req_vq = NULL;
 }
 
+/* Read the discard parameters; false if the device advertises unusable ones */
+static bool virtio_pmem_discard_config(struct virtio_device *vdev,
+				       u64 *granularity, u32 *max_extents)
+{
+	virtio_cread_le(vdev, struct virtio_pmem_config, discard_granularity,
+			granularity);
+	virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_extents,
+			max_extents);
+	return nvdimm_discard_granularity_valid(*granularity) && *max_extents;
+}
+
 static int virtio_pmem_validate(struct virtio_device *vdev)
 {
 	struct virtio_shm_region shm_reg;
+	u64 granularity;
+	u32 max_extents;
 
 	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
 		!virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SHMEM_REGION_ID)
@@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device *vdev)
 				VIRTIO_PMEM_SHMEM_REGION_ID);
 		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
 	}
+	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
+	    (!vdev->config->get ||
+	     !virtio_pmem_discard_config(vdev, &granularity, &max_extents))) {
+		dev_notice(&vdev->dev,
+			   "invalid discard config, disabling discard\n");
+		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
+	}
 	return 0;
 }
 
@@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	struct virtio_pmem *vpmem;
 	struct resource res;
 	struct virtio_shm_region shm_reg;
+	u64 granularity;
+	u32 max_extents;
 	int err = 0;
 
 	if (!vdev->config->get) {
@@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	}
 
 	ndr_desc.flush = async_pmem_flush;
+	/* The config is read again here, so it is checked again */
+	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
+	    virtio_pmem_discard_config(vdev, &granularity, &max_extents)) {
+		vpmem->max_discard_extents =
+			min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
+		ndr_desc.discard = virtio_pmem_discard;
+		ndr_desc.discard_granularity = granularity;
+	}
 	ndr_desc.provider_data = vdev;
 	set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
 	set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
@@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device *vdev)
 
 static unsigned int features[] = {
 	VIRTIO_PMEM_F_SHMEM_REGION,
+	VIRTIO_PMEM_F_DISCARD,
 };
 
 static struct virtio_driver virtio_pmem_driver = {
diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
index 81082a4a215b3..82377a1ffe902 100644
--- a/drivers/nvdimm/virtio_pmem.h
+++ b/drivers/nvdimm/virtio_pmem.h
@@ -68,10 +68,15 @@ struct virtio_pmem {
 	/* Memory region information */
 	__u64 start;
 	__u64 size;
+
+	/* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is used */
+	u32 max_discard_extents;
 };
 
 void virtio_pmem_host_ack(struct virtqueue *vq);
 void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
 void virtio_pmem_drain(struct virtio_pmem *vpmem);
 int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
+int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
+			unsigned int nr);
 #endif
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
2.98.0.rc1.278.g4ba0cf19fe-goog


