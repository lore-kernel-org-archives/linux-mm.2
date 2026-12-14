Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14A12606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f00YG3gc
Received: by kanga.kvack.org (Postfix)
	id 3E03F6B05B2; Mon, 14 Dec 2026 09:02:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 369686B05B3; Mon, 14 Dec 2026 09:02:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 232556B05B4; Mon, 14 Dec 2026 09:02:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F27C36B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:02:58 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 876E514047E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:57 +0000 (UTC)
X-FDA: 85542754794.13.0F889D3
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2DAAD180014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:54 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=f00YG3gc;
	spf=pass (imf24.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256975;
	b=TE1qxUdNQ7Kxg3miQVYKjfeGw2pi5fOqkqev9tSWxwaXI2uHKskicMvtSgoX9sO9b/rNaj
	NbRV6RtPpMAhvuTd1uO7aZEX2oJEWtOAqcJYH0LkeRN9JkRtsOr+4qnYhUehu3wJjd3pA4
	kkaJw2QZ+fNIHk+6a/Ncbxf84y+C6Jk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256975;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
	b=JaBIwVcEpmMEg3GcXHSzzH2kbWJKeT9F/MC73ujGnhsmPPsoczxAlQP6sgWJwPs1UD4sje
	F5SCyRYGus11Lo5U+Tx9aU3r+AT5YQ5KIXduvTvWcohSgIV5vpq0Ol5M4kj/VAnBObEpiK
	A6r1X5lmTBYDpXdGr6jNuRf64xjSbNE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=f00YG3gc;
	spf=pass (imf24.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
	b=f00YG3gcpPvKB2NMc+aqfiqSCX0jpMg6dy9Us9uduCo6k7DVpO8KlEm2Ih1/qNoyM1rM9W
	gPokiDoLJ2au5wAmEABB2jdrQoX/iaGIUM0SRHpHMQUhhe2+6E5EqCRaPgDQqfG5CF/Ojj
	BgvrMxvavn9c+N+NxVD6KQut0/lJmEU=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-idCEYpl3OoWmErh3FZNY-w-1; Mon, 14 Dec 2026 14:02:52 +0000
X-MC-Unique: idCEYpl3OoWmErh3FZNY-w-1
X-Mimecast-MFC-AGG-ID: idCEYpl3OoWmErh3FZNY-w_1797256970
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3aff0659386so12672141fa.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:02:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256970; x=1797861770;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
        b=sdPHeNGatonNbZhinMgMLClWNCgyZT0ejPEHqxXyb4wwli/y2whS9AM/Yz4PRFycyI
         rgBcncBQ/M8hxDS3GptcJzeXLEcRT6oxmj1cCpNstxPh3oBi1ZPA6NnApPcEdId7tcsz
         eEicZ5cI10y5F5aNOFK1RVsB8lT59GsljZXUIqbspJynbaX8agQXTOAIZoygF2I36cnL
         QUgqxnby98CHCaC1i3kxbcQRcvN93Sj7iylowz3H7V7TvhXRc48uqajHAB4wfwiBABNl
         KJ5BXs9JwBArtctZ5SdBQYiQl3Ml2U9RT2EWIdN37EQ/GyzkP67rvuMqRc35onrZ2GKJ
         pIAA==
X-Forwarded-Encrypted: i=1; AL+hErHncaBNxGkLMvIgWj0f9CpqdjKvY5j57s4sw+kptmdE6A/VH4kWVsloPcSQdo3tZqJDeaAeGqtUmg==@kvack.org
X-Gm-Message-State: AB4q+uFaNEbbZfyJKG0r1Kkjax5oXl92AuIMpXtNBGDHSxkqd8dQvZZh
	GXcdiKSXDBVutWdabYZSqeFqgnQ5ojdQEUTZoRIBJdCuQXWonmzAYzmqiA3SyQoH3fcmm6Dvepr
	fm3O/wZKz9oZCr4YjwRqiAzpJZ7w58PLM8m8l4VyfH9iXxx9JNheX
X-Gm-Gg: AZFdTZfIdZ5lPpYZECtiBzS0vIpdRb54iEIWE4J5W0SIY/hugbQrAskaFXWSaJe1k6P
	H74w4/QSrkk2jeBaVsX7oP0vuV9YIugKevhzJlAUM0fANxFtgPG0ZL594FaQ++cudvC7f5OgWCo
	ulKWfKpDYEXf25BQnPv7cTaCpOq5Fy02WHYUs2LCq/+k4jhZvUcWjHL30ynEzKgjOm1UEvoJdbG
	7OFujx7Wm02hbT/u81nOG2EMPXOhsm19ZyvwMUk7hGGYPhMZ8yprY9uJJy0QpkdLMN/9Mv+2/PS
	U+Cw0/o0sOQeMalMUFJhqeVqQrY3oFMqrvzxOC2eNl/OxagsXdRqs2r2UKKdUglPnO9hCOiWwDh
	ZeLvIJ9G+xJAD72a4rMh8UmBAIHI7WtCqbU80oUwS7w==
X-Received: by 2002:a05:6512:3988:b0:5c4:ffcb:e05e with SMTP id 2adb3069b0e04-5c5189b59f4mr1403400e87.67.1797256969446;
        Mon, 14 Dec 2026 06:02:49 -0800 (PST)
X-Received: by 2002:a05:6512:3988:b0:5c4:ffcb:e05e with SMTP id 2adb3069b0e04-5c5189b59f4mr1403337e87.67.1797256968455;
        Mon, 14 Dec 2026 06:02:48 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d989esm11575317f8f.32.2026.12.14.06.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:47 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:43 -0500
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
	Ruben Hakobyan <hruben@meta.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v12 02/11] virtio_balloon: submit reported pages as
 individual buffers
Message-ID: <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JQulLwsblChoBW3pIFU7OOcfwq56pcl2XZDqQRm0vPs_1797256970
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2DAAD180014
X-Rspam-User:
X-Stat-Signature: ea5oiopwmhqza6qto748useui3131w3o
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256974-559330
X-HE-Meta: U2FsdGVkX19MJEZSEHFWTQmasV6jwIUmWdhwnepbQIQsQaZdaFolVHrP0GpgFN95QdezNxqcthn8JOqV25J7JX4JtPrjqheOL1j4aAItYc6x0Qc8qVhyXhDcP0ULGZkmOBXOgb4/cLINqjHGYmBSwtyDLtJ35h1YjvXZHyBCqsN05ZixlfWjUJy7yrkLHIjEw2AMOwhP3aMUF+scXPvN/NgjGibN2f7J05ft3sGcHMyZ50YpMZBYA8qjdu3pGhnvwsRO4oUpBTK6OgcyIfnTmvs7BPIe5SA6wx6FKKQKs8OkPJ5mwJTvseHTvz8KIcReqHeaxjt1M+Y8tbIbF54cphFvSdAGhgu+3OcWSbydHS8LmCtJNk44rDXUxCXIOp9muwratnCQD3mDvn00pZX3PPM1OSdd/vPfZycKHCBLvQRfT5N96UusbLzwNnUJeinSE/aCNzqz9n3q1ozHbQL90ujw/k93u5YVmhLSm8lGXToxGtVPbjg7U5pFUCA2pPCiFgSncO3LtMs3aTKTVVlMEw2qP7kLzc8rsxgmrDG+SrK1NRbzOzI5CWMxVfkvc2oA8nCnsAmslOpZ1UL+sGWjtQpe/xcsp9zGx7Kj9cLjcxaOOFzhOLf7MJpbT/VVDAiZkjU01L7lwsf4wzzJnDMnZf2f02t6MC6XWIZCgWcjeIOWgM2bhs/VP/ZsWERNhGOP1TPSu6HNxbaXDMK1MzEZgF9Vs5iF6PLR5F5u0vfw7OWvHCfWsaaPf9yVssFB1/x03Jk5aYIxI3hhiYd3hOpfyaTH9nCX8xR+gMpyglN1L3MJ92JZvF3leqnhq2DkC+HLSCrMxBMtpJonDGrG8oyMR/6nC6oaNdCin50qpYK5AiWXRFRgdUPDWZ32bQmv6cS41gpL1m3A9EGLn6mhCnK9z73kLPhvRUE/qHV9JdHvBoz5wJFnmx7B4/+Z5AshDAo41BydpMQreH9L80qcEHO
 01cYtHVY
 iLzbm06LpKHmL3h8eBqaW3xWpGSZrT3dK3JrwEGtvsFewhIPpAoFE/MF4mfC6RXX2r29pjA8drd1WQJOHH5xl6yUbX+b9DONQTriWv1672CAVoi/G+Z4mVjNIwu70hgnmN3phL6Dx3DE1rWljHAELpEqNIkQ2QYrUYLsraQRz0Re5uwIJptwGX/OxrhCtweYkGNGHNirFK+LkGW9V5D1Y16mI8rIA8RKHKqzJUP5L91XzEFfp1axO4V3/+545pwqxmW4BnrCYhrLnEj6K2uj2fu1Vquf/u8wr66byOfh8DyV1ne6LRJfTKojeMZY9fMCbspDiHtcf94LqscC2c9QuOLs7e6/EFQSL6p3XsYkM54V7DjBv2r1PZH8h4MIRbh1q1GHrRkz+OzzNIwp4yi2JJ9T3Ltnxk0iItFomjrsP4+fPEnaOSTAzQ1p/CRuLhKLCW89JPieRbe24W/Vc9sRalzwRJ43qm9s9E56i2tDRSqaqqrq5ZLsxO6gqrjRxJWZglLtmefSnB/vbfnOnpd4J1TNi2+zELl3QXbw5mRU4UPJsPB6ZkEwpT64l/GUthIptXvzZrvEYr7KpESgFihHUyWzLAORRWETMsJeixYPN2J2k05NW5cLNSj7osXdX+A8Nq/xtetv8NA06wPocFscfX2DEYfiAeOC6iN6uKbNYk0+AzZxNs3rfJ9OKuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The virtio_balloon driver reports a scatter-gather list of free pages
to the VMM so it may discard unused pages.

For an arm64 kernel with 64 KiB pages, the default reporting and
allocation orders allow entries ranging from 2 MiB to 512 MiB. If the
report contains a sufficient number of large entries, we will end up
with a descriptor chain that represents over 4 GiB of memory. This
violates virtio spec, which says:
	Drivers MUST NOT add a descriptor chain longer than $2^{32}$ bytes in total;

Specifically, submitting $2^{32}$ or more breaks Rust-VMM.

Submit each reported page as a separate virtqueue buffer instead of one
buffer with an sg list of all pages.  This also avoids indirect
descriptor allocation (kmalloc in the reporting path).

To avoid multiple buffers causing interrupt storms, keep callbacks
disabled while we wait for an event.

TODO: as an alternative, keep using virtqueue_enable_cb_delayed
but add buffers after there's space in the ring.

Note: if the virtqueue is broken, wait_event on
virtqueue_get_buf hangs.  This is a pre-existing issue:
the old single-buffer code had the same hang.
Besides, no one removed virtio balloon with surprise removal
(which would trigger broken) anyway, no point.

Reported-by: Ruben Hakobyan <hruben@meta.com>
Tested-by: Ruben Hakobyan <hruben@meta.com>
Fixes: b0c504f15471 ("virtio-balloon: add support for providing free page reports to host")
Cc: Alexander Duyck <alexander.h.duyck@linux.intel.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <02257263433b001cd0a55a52486857df81dd4246.1793057483.git.mst@redhat.com>
---
 drivers/virtio/virtio_balloon.c | 59 +++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 14 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index b30a0ca262926..eb84ed9d93cb5 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -205,25 +205,53 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int unused, err;
+	unsigned int i, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
-	err = virtqueue_add_inbuf(vq, sg, nents, vb, GFP_NOWAIT);
+	for (i = 0; i < nents; i++) {
+		struct scatterlist one;
 
-	/*
-	 * In the extremely unlikely case that something has occurred and we
-	 * are able to trigger an error we will simply display a warning
-	 * and exit without actually processing the pages.
-	 */
-	if (WARN_ON_ONCE(err))
-		return err;
+		sg_init_table(&one, 1);
+		sg_set_page(&one, sg_page(&sg[i]), sg[i].length,
+			    sg[i].offset);
+		err = virtqueue_add_inbuf(vq, &one, 1, &sg[i], GFP_NOWAIT);
 
-	virtqueue_kick(vq);
+		/*
+		 * In the extremely unlikely case that something has occurred
+		 * and we are able to trigger an error we will simply display
+		 * a warning and exit without actually processing the pages.
+		 */
+		if (WARN_ON_ONCE(err)) {
+			nents = i;
+			break;
+		}
+	}
 
-	/* When host has read buffer, this completes via balloon_ack */
-	wait_event(vb->acked, virtqueue_get_buf(vq, &unused));
+	if (nents) {
+		unsigned int unused;
 
-	return 0;
+		virtqueue_kick(vq);
+
+		/* When host has read buffer, this completes via balloon_ack. */
+		i = 0;
+		wait_event(vb->acked, ({
+			for (;;) {
+				virtqueue_disable_cb(vq);
+				while (virtqueue_get_buf(vq, &unused))
+					i++;
+
+				/* Stop waiting if device used all that we added. */
+				if (i >= nents)
+					break;
+
+				if (virtqueue_enable_cb_delayed_max(vq))
+					break;
+			}
+			i >= nents;
+		}));
+	}
+
+	return err;
 }
 
 static void set_page_pfns(struct virtio_balloon *vb,
@@ -655,8 +683,11 @@ static int init_vqs(struct virtio_balloon *vb)
 	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_FREE_PAGE_HINT))
 		vb->free_page_vq = vqs[VIRTIO_BALLOON_VQ_FREE_PAGE];
 
-	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING))
+	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING)) {
 		vb->reporting_vq = vqs[VIRTIO_BALLOON_VQ_REPORTING];
+		/* We re-enable callbacks after add, when we want them. */
+		virtqueue_disable_cb(vb->reporting_vq);
+	}
 
 	return 0;
 }
-- 
MST


