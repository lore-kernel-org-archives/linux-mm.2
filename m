Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A088606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OCznJGcd
Received: by kanga.kvack.org (Postfix)
	id 2338A6B05B7; Mon, 14 Dec 2026 09:03:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E36F6B05B8; Mon, 14 Dec 2026 09:03:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D3056B05B9; Mon, 14 Dec 2026 09:03:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E01166B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:14 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5604A1609BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:14 +0000 (UTC)
X-FDA: 85542755508.01.672027D
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf30.hostedemail.com (Postfix) with ESMTP id 049708000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:11 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OCznJGcd;
	spf=pass (imf30.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256992;
	b=hDPzXODWt3ks2Nu3ZxUrSNhKrHddr0evbSCLOtBzii3d2hVese6ggidzFtQTiQZd9wxWX/
	KXbC2fLq2g9JnQDuaVeWrcPl0KYfTsw9LDvHvoUpQSn4TwlTB3mXzGJPfvUErfIvJ9vIT9
	0Kb8z/iSrxCLlLytp396reOZrFWM/2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
	b=UJn0sUP7IeZzVzZqig7fHF8RHSB4JjaV7rPQyLvs/LTsvCIvJUp3tZ/vyRkEoFNEq1gHg9
	KUHVlbBMP4gIZkr8CsXFeWICdoNyqCJ7LMX6b/nfHL4Uxdxxh/XxNw8K8jZ2mrZxN9X49x
	AP4Pzed1NpR5egPV8Am7EM/QUVZ4ais=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OCznJGcd;
	spf=pass (imf30.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
	b=OCznJGcddCwA3GIGSc8h/7xhcKuqihoIfDNVgV5TK1dPTYCKllS+5nhSNEXYWT3mhTcCwa
	GwuJSsJ0hxezXSwMKinn1Cqe02x6MzF5mR/5iuu/6o+1PN4aG7J3JyB0VJAaAR7ZTxrTsB
	ug2/pL4xBjyRVICJ3q6QXKtOViCTXNE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-gRjQwEqXOa68C6WX_ApkzA-1; Mon, 14 Dec 2026 14:03:09 +0000
X-MC-Unique: gRjQwEqXOa68C6WX_ApkzA-1
X-Mimecast-MFC-AGG-ID: gRjQwEqXOa68C6WX_ApkzA_1797256988
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4aae099f5baso1929356f8f.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256988; x=1797861788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
        b=Di5c+Gy6ldIw91W3XdiQtfarwq3F2GXXAwph50v8RFoyRvU92L2espRrZel8lCZKuh
         FG4egoM8JfsGfKd/84xVdyjTlvsPVRJBlpID44DPYXdzqsFez/xgoCXQGA+USFZxqIGp
         YiJukr2sdb3++yiZS51TQ5x7J1U/YM/UbOmPaXLKdSbQtnSuerLI8SFJZvTcDWWgM9FX
         cgdJbn8TDXtfHKcs1jhCNYfWs/cvPH3S091RCkRqi0WWt/KC7iclVEqcIwAQamJFSYBK
         F1OCCPIZuJjpVHgHIawlLc1xPGBItqdu1aigB5d+VWA1JQM7D+vEs4W8DdEyucOwwyqP
         MFyg==
X-Forwarded-Encrypted: i=1; AL+hErExqdk7gDxyA5fAswQ7N5+LD3JNZ0SpfyYtLvR3sISfFIUgg0c6slee1P/gqOIHwhiKr8eLMvT/dg==@kvack.org
X-Gm-Message-State: AB4q+uHLcFrzQ8Jmxff4L81Wd+4KXAzyo4lqJwIif88Tj0IxchUDoig+
	kTnS2VLpR5rOA6taBSfVKGLOddmJuaZ27ENBSoBjZlx6ig6hhqcwW8t5lZ+CwIQrElWnZJ4SXSs
	N/Rxea9tjsWo2FPqr1Q1dgdEcbRl54JsT4Pqr8Gdl55H+B46Y/nt3
X-Gm-Gg: AZFdTZdw5cmhFS5RJLJUcQ5l3K2hugh6n+hsVkI+j7GCU5LuO7UpGw/x3L8+gPfNVNf
	OkC8lGEqTM3NpRgFNMX8Dx2cugJHKz0+Nab+NlkUrcNVOoKLTtL01574NPaNtAuXyDV6B1RaO5T
	apwXi7zlEPZ7iSyLK1bUJ74zfwSA7a486xV/BwFQkAJuFfVldtWdHdvJImzx4m9Ok+/XrL5DUmP
	PlwbqBgth88fv40E26e1F3Opa2kCJr2v3KRD2m0KauHkBtXcEZ+/yhBepEND/0PZIWpjO+A1nRo
	IHdmqzZRzr5jxwEe63L8u7YKTuUy0r8JD7ebE+Zd0UucQnGIp5LipXCeLz7wjWISDsli5IwY866
	aYBvoQ0ZKKNSnWMKKeA2yJC0xEagjzdsZJ6K3ZRGDeQ==
X-Received: by 2002:a05:6000:2ad2:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e4e6c7fe29mr8547899f8f.13.1797256987850;
        Mon, 14 Dec 2026 06:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2ad2:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e4e6c7fe29mr8547821f8f.13.1797256987043;
        Mon, 14 Dec 2026 06:03:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm10633630f8f.9.2026.12.14.06.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:04 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:02 -0500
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
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 06/11] mm: page_reporting: support host-zeroed reported
 pages
Message-ID: <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: D28y2YWxB-YGTDRWeXAhJUm0Xk-WUSjd5lgCIJJRaK0_1797256988
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 049708000F
X-Rspam-User:
X-Stat-Signature: 5p6h8oxn3axqsnp3hxapc7e5qourz3cs
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256991-99920
X-HE-Meta: U2FsdGVkX1/DfdjCzYKYnoUCPFnplIXQogpyKIWykuLaWbK5chqL7CJxwaNEFtM8kNYRnTRBTL/KprYqP1qWfx2ZtRuFlxsNwVmhKP2ooKXK7ut/Dr5SO8vWXIDglfI0OBXLA38Qof02IftxkQr927uIvEgWAR5vhL7WkYsOqZqb1Q2aYA0ci4Q7BGfjDW4+fjEZBjikCNwS5gW1b0WJfHpGwobgzWsRp+L97yHSU2b4Nb9gJJxeYLj/4YEGvTEo88xNFiRrJY0ECH70605q0QqLisXPQySVZlvVDMUiqexCedu652PQdfAqDVa5o1lvr4PzddjY2/YtrivJjYvcWL23wdz828e+wBXrtA9ZtK5TBacnLF2WG1+HfF4/FJQ/gcyCEGbEU4iluhRst5dQ2/9HKT9sSAywvacsNSfKzzpT2Ul4xSR7KWoElq2aFXoTnGBfAmG13D5YRgjdhTrRSLtvdmr/fpOrZFBk2dzkp0bRtxf3Y5XBZhOcKbS0BBvjF2FSiuyZIOi2eeR2ZHoqT/tQSaoyeQ4bGCQEZxss0FeC+b9+j2hzHX4e8KZih3YHSk7fYsozffAibVEXvQKnjKKOG2+uUtpvpwkv7HgtTZq2rCL6pKPz3zxo0BRADCoYSnaIPhWF7rywxU/IhH6QL1cPLgYptKAgALitLfgLGePXFXvFE/Y12Oh2jLIw4sJYR/X/nGIfr+LTNNVggbHbpMcGNP4F3tg7qUmLAg4BeHYXRnY9BiZigIK+5DO4BmLdemNXMGtppqDDA3zhpSL8u3njnT5cl031BPZUA9DfpGqVD0Lna4U0VLuVa3/Mw4kkDMJdPcaOy522nl6XLKKraezARXABE9+73NDb1Sdoph+dA0ovLIw9rMWXCwEMXWlfs9OJbG9OwByync3oQ0exJt9WllV5QKQcLQ3S/54QOgQPnDXtCf1zdXWeni8PE23MNHaLXTSZTvf6295DYXt
 wCwUJawd
 27D9IfNRKBgTyTUmsCRrcsGirAtjxuMGOrHROIeBKiRpeYbKHCyj77daZUtP2bfktXDBWkO6n4z0c3rGQ0h/zBXaWtQr4oNC4yiTizdu/8+7g8GYalx3/jeHTTO6gaTOo8DmlFOgRFbT3tZyo8DRXWXbdY7gGSbohi3bCw7PtASMgjKhav0okESx5eX0uup5wMPJ0Of+daKvDlaou7JPL1Y90/iJ1gI1dc8fi9Tr2KYfGCdJ+1I4hl6xOgcsarqkoRXWqS5rLv9dFoBLLAK6Zj7ptf9/glgNNUW4H5TWVxlX5ShuAedsRJFt992TnkuCoKSzZ/RiTcrGtKzLBspXuenHqCVSLwGWGD0vuP+SDbW1mXZNEFH5oLpG9By/3C6YSs0Ssv1f1zd4hYelwx6XdN0Bp9O6Eo9UZ7OtKiTKbdOR/Hv2fWlLHb1gls2FXLveLSeGLXhnxBqnLq+X/e52UXtNicgE1cUdTL0zTF/2UYr1Kxl+qaN2l8KCBt9XJ9gQ1VXTykwLnuY12Ts7jtPUpL0BpZ4lKbaJp3rw8gN4MMgSPZ2SFWDPcZl5DNoUe/oCRYy0p3Ne9epJ5JgZ1dtJEAGtdKpyX9d6qYof4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a host_zeroes_pages flag to page_reporting_dev_info, allowing
page reporting devices to declare that their host zeros reported pages
on reclaim.

On successful reporting by such a device that guarantees zero contents, set
PG_zeroed.

Note, that hosts zero the pages for guests, safely, even on
architectures with aliasing data caches, and even without knowing the
guest user virtual addresses.

Specifically, ARM64 data caches behave as PIPT; KVM handles cache maintenance
around stage-2 mappings and invalidates the whole I-cache when it aliases.
On aliasing MIPS, host unmapping flushes the whole D-cache, and slow GUP
flushes the host aliases of replacement backing pages before KVM maps
them.

Any host that can't handle this, will simply not set the flag in its
page reporting device.

No driver sets host_zeroes_pages yet.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/page_reporting.h | 8 ++++++++
 mm/page_reporting.c            | 3 +++
 2 files changed, 11 insertions(+)

diff --git a/include/linux/page_reporting.h b/include/linux/page_reporting.h
index 272b1274efdc1..49adfc5d45804 100644
--- a/include/linux/page_reporting.h
+++ b/include/linux/page_reporting.h
@@ -13,6 +13,14 @@ struct page_reporting_dev_info {
 	int (*report)(struct page_reporting_dev_info *prdev,
 		      struct scatterlist *sg, unsigned int nents);
 
+	/*
+	 * If true, the host zeros reported pages on reclaim.
+	 * This includes any architecture-required cache flushing or
+	 * invalidation, especially on architectures with aliasing data
+	 * caches, so guest accesses observe the zeroed contents.
+	 */
+	bool host_zeroes_pages;
+
 	/* work struct for processing reports */
 	struct delayed_work work;
 
diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index de587be178010..841dcd64777d1 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -127,6 +127,9 @@ page_reporting_drain(struct page_reporting_dev_info *prdev,
 		int mt = get_pageblock_migratetype(page);
 		unsigned int order = get_order(sg->length);
 
+		if (reported && prdev->host_zeroes_pages)
+			__SetPageZeroed(page);
+
 		__putback_isolated_page(page, order, mt);
 
 		/* If the pages were not reported due to error skip flagging */
-- 
MST


