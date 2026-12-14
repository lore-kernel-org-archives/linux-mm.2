Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6CB4606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fDTMB219
Received: by kanga.kvack.org (Postfix)
	id 283046B05C0; Mon, 14 Dec 2026 09:03:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25F666B05C1; Mon, 14 Dec 2026 09:03:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 148EF6B05C2; Mon, 14 Dec 2026 09:03:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D58486B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 420E8803D7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:39 +0000 (UTC)
X-FDA: 85542756558.15.876BE31
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf05.hostedemail.com (Postfix) with ESMTP id E240B100013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=fDTMB219;
	spf=pass (imf05.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257017;
	b=1Wk2sa1SFVFN2Dm7vMy8Mb6vh4lqc9FPmpEHT/JZ5OwTbhEjtq18+4d6OIBlg6LmCnNZ/J
	BUKHleyf/Wblo87nLQSSQG67PGZD6nyqBRDShp5pEC/uBQiKolnBU4UhTd/CHRlI8LhJCy
	biP09/i+hG8Mkxt2XH2K/fbFcXbuYJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257017;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
	b=nhLYOIJL+kVoTpMPD25wS4qt2eA/vU3woDlBuzQqWP4gdJyMuJQ7Zv/JzBMMdTQFkZUfXe
	0YGp2A8djnw3t555STh+gI6Od0Y4zjMtiTeRyHoCSWPeL5DCfKQALQeo5yEzpk8nU69Gk6
	NeJcV/UDLVndzNrWA4on3kFV56MrPW0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=fDTMB219;
	spf=pass (imf05.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
	b=fDTMB219MFOfAV+QzlAJdWFbYACRSAlNlpPMgm97zgzbqYUUt8lq8K6Mlfd2Lu/H2xExSV
	YNH8KycZbyuAA9NTcNc6H3B/TcPsSa9BjlD8C8T7wxx8ZiuPg9WL9dwTvZJK5oSmwpSoGG
	gI6iFkJnt4twkk+bGOdmyoAR8MbJ9LI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-rB6zrk4BMvyHgxZCRr56Gg-1; Mon, 14 Dec 2026 14:03:34 +0000
X-MC-Unique: rB6zrk4BMvyHgxZCRr56Gg-1
X-Mimecast-MFC-AGG-ID: rB6zrk4BMvyHgxZCRr56Gg_1797257012
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso19172225e9.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257012; x=1797861812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
        b=j9x0h0t0ms/X+BaPzZt76Q7aQ2zZhBb6ZzYXbK+XkatH4udh25mNyvVQGdDC98KBeB
         YfC/XWNQGJHgeDlFqf5qLZpbZNRNcWhieb9D5lVufvesgf6MivsPYziFSqPJcz1pxLID
         QyA5o8GuJyTH7U5UHCxsZ+Je7hUGVep8IfAK2lYZVFGwWoAuyGl1HW0a+skVKop22qro
         29qMrILTXuEUzRwKTS+gZH8smqP350CvwNyQt+7Z1AHl8fQVduxF1sa9T47X178GMisS
         y8dB2LgMgvbcG7XAtB8w2eApkr8EgWXkcjRPSP9ehMMB7pYfJgd1VQO/YKAnD+/odGUB
         ycSQ==
X-Forwarded-Encrypted: i=1; AL+hErHEtS+mA7mnsCQ0yRHm60PaFdN9tql7WvKXQpV6LWMcl0gzcveHdET3QEewHQVamSaFqsic/LRa3w==@kvack.org
X-Gm-Message-State: APuU4Z/+gHm98seywxiDDL+Z5yIcdnY20fFTNPPDnckFCp2KB7btAQI1
	wXy2Fe+nuJJdaFeBCUijK93w8BrNfJ4+OWw3t5f2s1AeiFt21e5NT2Ps7cLJ6/i0ETg35qSulP2
	cjZwMv1wvd2Dgs5W0xMGToV43xbZIZt6+XP1ywr7JsuZagNXWJPj8
X-Gm-Gg: AZFdTZemf6RSNuCLgiWH9K7j4aWFKo6qCVcju+yfJE3sqEJsxz0bzR64Rf+EP+8aBjD
	qAE2IqgCBuwktCNrHEwdnSyNCdrph8bJbbJANHxHJ1eUHnBDmX04RC6/uY4Dmf1MRKglWCzwxBR
	SYIzhUmfisvBKDy5Odz8KsKFPJdiG67/PGRfa+6TKeUaLFhItNPOKBOUUpRcqA7Odx4GPTymJFV
	cCsl9iRn694/7kmVN6jcfCJkvPaF/AlrRegBHjWEsKetTtEIYs9eg61W5gyhHgt3SZu6+x4VFtn
	J+sl6/LSmd/onZV0VhtrI7ilHzPeDpKId2WHuUGcQDGj8p15awm7U1Fo/h1NU8yo/HGDnCI7uHv
	lRbMGmfzqhYwvFjjS+Uj9FHSHSTwTCEqxNaLYY6m1hQ==
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr123821785e9.35.1797257011583;
        Mon, 14 Dec 2026 06:03:31 -0800 (PST)
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr123820895e9.35.1797257010687;
        Mon, 14 Dec 2026 06:03:30 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm1274695e9.4.2026.12.14.06.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:27 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:24 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [PATCH v12 10/11] virtio_balloon: add DEVICE_INIT_REPORTED feature
Message-ID: <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XGWd-fEeDzhKqZyVQQC7xMPSFjb3ngB0vICBl7oKMA8_1797257012
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E240B100013
X-Rspam-User:
X-Stat-Signature: ot4n8mf16su8czkgt5xzunto8hobuoc8
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797257016-978372
X-HE-Meta: U2FsdGVkX1+D5vdOIus+GmoFo7vKFX62VxIBmeqKnAZeUrXs2KbJ8/5iGZfDzpwjB0C7LnuqaDZmMY3k6dpFfsZ/US6tXTLjdBDBw5E7vsoY+udzbQR0kNyYqcFCPZlgltVWdCUfw0DPOCNBJu6Ta3doFwIPfpq6+DNTJGU4q4E811Iezo71cWSgpF1MdlrRyOp5zKwuG2XdmmX+Op0xfdKZvHc+dWsnPQF0SFzRIXpRrr1ecELjhq3AHO4dRPAFy3xAxoY5beYH9WZ/Z4CaPRWw1k8195QOIRWHaZEvQy4tmNVmW6B2UnO1pLfk0p0O1pU7MBZ7DzsYVJR1DOr3ym6F6mOhA0rVqKmNGTmOmyIsIP6MgAQfrhijuMHlq7kp6BRkZegwLfiC0FZal0V2rFOH7txoFH9Dl1iRFEXKC70kbYuNb/vFZ0QrSXP75Gh2DFPxVltgHTvMogtr9xOC9s+7fGn5ecnjX6Dw5sjBXrv8BdjBRPN2oYDqE97Gdqi1W1w7jYV9tQ2Uuz5482AhudSL9/f4gh2nwHYmv45ARJCsxjWRrSDMmftd5Bu/uPrn1E098G4Gm2cVT51RpoG4AgCGa45ooQmERr2iiFvxp+AESpLR0HnVs1bOBnwRjaW/zYPN8I02Qi57/L1gIetYdW30/pu/GwA9NGTG+bp5e+EHvgwEKBbN2cmGc8hb/6KyO97NSfvOY2Yvl6HsV/1S4FJtfxSMeGqg6meDG4kBxTm1twiTMiYUc433REf9V8VpYfjzpyD3wuF5UZoesAhPcFd/GVdwwo+KltpjwNti2p8sMttbVC6u9oYl1xlZ+EWkjoF/tj8x4YkQ7QPTPxZn2fAUI8HZJ3KQoOzges8X5JEtoy2rKWeHjmTU4F1SszAndMxBOctjVJ0xDyvKayiMOje7ObrAXRW+mCgpU1zWA1O0q6JjYkFNJI3U6/qYc4L5bCpEP/zgTlSEwN1e3U7
 EuWmrcSM
 mq+tq9srtAsJDs9lhoOuyJBIr9QvTz/zGMZiyD14/7GARv57Wbdysk1I8DfPaXcQW3e3+BZ9FFFCS82ZUjXzuqSiNa1bzkF8pekdmQxOb83a/M9ymWFTNwfRntgHDAjbSOd1cUHsmFTq/MY7k1WfMiteFojYwf7BRlO/ghpCvRMSe/WDJ60VRKkEzVwYIkfSHDGTQjA7iv0MHZqgB67fDctOn7tzsRnABuW08SzTxRPt11VhwcbpkCAc8nCTYaqUohqPVJVNM95l/YbcG5Xv5v3RC68Yc0gqy9XcFtmOZ/b8pfKXQKhLezoHArp7DafzhqwqJkwxrn2FV+yyEBq6e6nQn4I5pZI9vcWtk1xv8kPJY53XTUpT3lJZHpv+rCCpGDoj6EtifjHd1oWMozXvm7yJSJ96tx204B6mxJ1cgy76VMq7ORPh4UFZu/vNhGMfxxScbY8ac+Bf1EUlOtUsruW+n6UHC/IcUmEOFoeD6PoZCFMssjN20rY6bDKNGS783CnnAwosRc26HwN/eTxhHvSud8/zTdx8fyRRTflfFOtzQLdy+FRQ1hJPWkiWhq3vkOaYGAiR697hsxKzoeico98S59tgkLQU/i8hR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED (bit 6) to indicate that the
host initializes reported pages to zero before returning them to the
guest. Advertise that guarantee to page reporting and verify that every
completed buffer was consumed in full.

DEVICE_INIT_REPORTED depends on REPORTING. It can replace PAGE_POISON for
preserving initialized contents when init_on_free is enabled, since the
poison value is then zero. Nonzero page poisoning still requires
PAGE_POISON. Do not negotiate DEVICE_INIT_REPORTED for encrypted guests,
and clear it whenever REPORTING is unavailable.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 drivers/virtio/virtio_balloon.c     | 27 ++++++++++++++++++++++-----
 include/uapi/linux/virtio_balloon.h |  1 +
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9d93cb5..142f11394b6fc 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -19,6 +19,7 @@
 #include <linux/wait.h>
 #include <linux/mm.h>
 #include <linux/page_reporting.h>
+#include <linux/cc_platform.h>
 
 /*
  * Balloon device works in 4K page units.  So each page is pointed to by
@@ -205,7 +206,8 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int i, err = 0;
+	struct scatterlist *completed;
+	unsigned int i, len, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
 	for (i = 0; i < nents; i++) {
@@ -228,8 +230,6 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	}
 
 	if (nents) {
-		unsigned int unused;
-
 		virtqueue_kick(vq);
 
 		/* When host has read buffer, this completes via balloon_ack. */
@@ -237,8 +237,12 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 		wait_event(vb->acked, ({
 			for (;;) {
 				virtqueue_disable_cb(vq);
-				while (virtqueue_get_buf(vq, &unused))
+				while ((completed = virtqueue_get_buf(vq, &len))) {
 					i++;
+					if (pr_dev_info->host_zeroes_pages &&
+					    len != completed->length)
+						err = -EIO;
+				}
 
 				/* Stop waiting if device used all that we added. */
 				if (i >= nents)
@@ -1088,6 +1092,9 @@ static int virtballoon_probe(struct virtio_device *vdev)
 #if defined(CONFIG_ARM64) && defined(CONFIG_ARM64_64K_PAGES)
 		vb->pr_dev_info.order = 5;
 #endif
+		if (virtio_has_feature(vb->vdev,
+				      VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
+			vb->pr_dev_info.host_zeroes_pages = true;
 
 		vb->pr_dev_info.capacity = capacity;
 		err = page_reporting_register(&vb->pr_dev_info);
@@ -1221,6 +1228,11 @@ static int virtballoon_restore(struct virtio_device *vdev)
 
 static int virtballoon_validate(struct virtio_device *vdev)
 {
+	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT) ||
+	    (page_poisoning_enabled_static() && !want_init_on_free()))
+		__virtio_clear_bit(vdev,
+				   VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED);
+
 	/*
 	 * Inform the hypervisor that our pages are poisoned or
 	 * initialized. If we cannot do that then we should disable
@@ -1229,9 +1241,13 @@ static int virtballoon_validate(struct virtio_device *vdev)
 	 */
 	if (!want_init_on_free() && !page_poisoning_enabled_static())
 		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_PAGE_POISON);
-	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON))
+	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON) &&
+		 !virtio_has_feature(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
 		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_REPORTING);
 
+	if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_REPORTING))
+		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED);
+
 	/*
 	 * Disable indirect descriptors to avoid memory allocation in
 	 * virtqueue_add during page reporting.
@@ -1248,6 +1264,7 @@ static unsigned int features[] = {
 	VIRTIO_BALLOON_F_FREE_PAGE_HINT,
 	VIRTIO_BALLOON_F_PAGE_POISON,
 	VIRTIO_BALLOON_F_REPORTING,
+	VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED,
 };
 
 static struct virtio_driver virtio_balloon_driver = {
diff --git a/include/uapi/linux/virtio_balloon.h b/include/uapi/linux/virtio_balloon.h
index ee35a372805d4..17de46c629c2e 100644
--- a/include/uapi/linux/virtio_balloon.h
+++ b/include/uapi/linux/virtio_balloon.h
@@ -37,6 +37,7 @@
 #define VIRTIO_BALLOON_F_FREE_PAGE_HINT	3 /* VQ to report free pages */
 #define VIRTIO_BALLOON_F_PAGE_POISON	4 /* Guest is using page poisoning */
 #define VIRTIO_BALLOON_F_REPORTING	5 /* Page reporting virtqueue */
+#define VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED	6 /* Host zeroes reported pages */
 
 /* Size of a PFN in the balloon interface. */
 #define VIRTIO_BALLOON_PFN_SHIFT 12
-- 
MST


