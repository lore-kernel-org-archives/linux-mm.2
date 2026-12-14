Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40190606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MbTH6+8L
Received: by kanga.kvack.org (Postfix)
	id 603386B05B6; Mon, 14 Dec 2026 09:03:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B7A36B05B7; Mon, 14 Dec 2026 09:03:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CAD06B05B8; Mon, 14 Dec 2026 09:03:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9E2076B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:09 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2F1A2120548
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:09 +0000 (UTC)
X-FDA: 85542755298.27.EF31D2F
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf28.hostedemail.com (Postfix) with ESMTP id B97C0C0029
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=MbTH6+8L;
	spf=pass (imf28.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256986;
	b=mwDuleBhL6ECaQKmcI7Q89KQIt6fTUAt89qnzJgWXC8ioDlQW0BKgXk2VcT6EI6rzlwvyT
	0XwXaSdiBAo5w8t79wmtHl3DWkDujk0cpJQuiAREFBTZbNepPH7EcJvl5ETormaeH0Ih+U
	ywt4jzWGv86LQLb05KCaoh9gVU36nt8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=vbRl83VWaMYc5xG7QPYhQpMsx0jlrXaTSqnaKBSF462lYzNVym9KZkQmz8PqLIJDGAun3K
	pi1FAEWKQApji/e2qlwcmwMxXaOTkFSuwA8SIr4bXXQ7D6oxX/JZGnFdcJonSXVd48Q6k0
	h8Q9D7vjAQGN81G/uSwc9lcJwSNKfiI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=MbTH6+8L;
	spf=pass (imf28.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=MbTH6+8Ll9//mursZ8f6wjr5PWzGigrVc1sm5a1c7YtLdmxlwNN4ht+KupCcafwTIrtIPV
	IthnJdn5e1kWlBeKCii47WIXklA57qgTZIYTZD5zkUf303TQFTHjAX+b3plDDEWoPGcCNB
	zRxRr+Yvpb8vzz/xD7xZ/qDer/GEw9I=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-537-VSSJjZyRMYu19TI6K9joiQ-1; Mon, 14 Dec 2026 14:03:03 +0000
X-MC-Unique: VSSJjZyRMYu19TI6K9joiQ-1
X-Mimecast-MFC-AGG-ID: VSSJjZyRMYu19TI6K9joiQ_1797256983
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso19169895e9.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256982; x=1797861782;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
        b=o88Bg6BaSU9br4ZxOAGUjj6wol9+10iS7b0iNRVxdQ+607dqY7CD1/AWKOo/c8vi8I
         I0Pi/iBoARHY0vsiDoENnUTpE9QukoyYKVZyh5LfQ+kAYQi3QIaXKM2NaWWsQ4pPdsaP
         vjkmh7RYJ8D+zEWF4B7wr83qDXx/018Bo9Cr/s692FkME73v+fbnZnHTJJSuKi19QmSJ
         7XEERNvfkmFPZXi30/4d+94Sks7hUWfMDbW3r/6mUNUubiKflMktLTzbDIN5Kz1UnHCv
         H7r3nCVoqYrYSdRD4HfjQ3NSZr44gQ9ZMCcOn4JMgan6VNoUoyo+PCUk1ZeWTdOHoR4s
         In5A==
X-Forwarded-Encrypted: i=1; AL+hErGcvXIwOJiT+75DAqeUAAcf+JjU610cxUnDzIokfFOeyNn/JI4pdZF9BjiGv+7Y5NYUHIj2TPC+Hg==@kvack.org
X-Gm-Message-State: APuU4Z/k/NIsQ9vPJmBHUdYSptfIzWOu9KDPX8WxUmINYL7CwcLZJR5C
	tszCblQ/K2yJrYB4Ds9CC+oVeW2j/MBpxPXeQKCBkDEpU/xCC9Vzdutba0JEY4O1InEiFRb3Qk7
	PBdRjWltkYi9xSvrhGqI0Cncsk4kLyCkZt6xCjutENn75SgbSKNrr
X-Gm-Gg: AZFdTZdAaxdebgGtG/o03/05CxCLsfeHKHjwxsPwamUQsHsnfx/vJTsK6HIEOsxtPVZ
	/Jj3kon2LOBzudOwYDsRTRbzEUT704RJEkn+iv1EV7YIr/zeMZVENFh/3fsWahvu/hPRhLyHBHD
	MWcjE3KTrHgvcJH5pm5YpwXTma+SbEUnT5LfV5IptZbIhcTkVEgcovaNIN36DQqh2/+sJJc2GGT
	X6NEWvXfxEeIy0O8Vrt0oh5hjJhN51lolbdKgXT8MmncKkIz8cTT5qXJQX7xauxJTfarWBMmg9N
	MKHACYgcRL+lJjpLKSVM25ZdS1vqBpZFXo7EPFOSTcqhnx94bZTQOIw6ZLJlJDN/48EYDlKgcmn
	ooHYMHTLS6tjTGm4gPU2kfYn0j9a3w/XPjGdEDfGRaw==
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46491845e9.11.1797256982537;
        Mon, 14 Dec 2026 06:03:02 -0800 (PST)
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46490875e9.11.1797256981893;
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm259628925e9.5.2026.12.14.06.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:58 -0500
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
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v12 05/11] hibernation: clear zeroed free pages before saving
 the image
Message-ID: <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TT989lXUT-9O3BFJTuaa4YCM591t95YvLpEGnG35JaA_1797256983
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: z7qkhd6nh8b5szpibhiknzqqg56zp3aj
X-Rspam-User:
X-Rspamd-Queue-Id: B97C0C0029
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256986-210498
X-HE-Meta: U2FsdGVkX1+YacKVu4bwYrFKgkwzDWM6suZyk/8XfI3ojWsazHrSaMmF2J4+7k+Fkz1OX96Y9O7XV9VkbfDU9iYMPQzdosULYNPrUPGtXIkmgiFJ2FLkePrgVKWo6ZCufbJ4mrFgAy1xeU4jIKMwwW/nKCnnf70noI+KRwV9bknzaZLQglT4eT4wYDqbb7PYp2kYqVegidqob4K9FRKkzWQvgcmdKyGLkVBoMthAeo2Qy2qh6sbY2CAX/WloeVBVeaSMApVquUQAXXpSh4zCVaebLx4+DkajNlKImnZk/h5svtopEUI19ZTsjt4I0GQgKewfuspJ15bKHnLK3IXkqJTrSnYRxpjyxe4HCopKnafi4lKVr9qMP8FyCMAbCTeVqUk+1L4D1QasUiMDgkA86z91ZuQyKTW93gT86Fs/6rFWkVA2Nl+rtecdTnuf/xi+2e6+50QH+Jg0nOBGrEuUDnctNQH1Yw7LGPFTapnYARIbRYwGLeLNUtde4nhbEh5gXWEBNb4vxsHOPhqDOPYfQRmYoDS1PZ3DCTmpNaEOnoG82RuZSE2Q/kI6uh1RW69q0idziuOusTmbV7B5IDCH6HPXebenInmuOkbx6wFisDYwhes0nQyd4F2pYvTM6pbkaSeX2mL1a7raH85qfIncQE+VCcdBFRWRdFf26NUBKsExmf9/hPoI6RRSAew4Tf7RGk761zQtCdeAlEIV5EAlyJcS5jU0tzOsr2sxdxADNLGIZnvZzF9Ur4eHwRYIbx/tyEHQ/fzOotILgQJkRMHd2rXe1Gf4iJHUXGHr4Kgf9+RHewi3Fh7tEqEfGr3x0Pnsw5A3Y59V4cHx1varpzGyrdhGeGFrP6+GodVIF7slEU8M8SG0Fbx/QwtON/xC2JOt3kKCxYibsumiLR1jsX2+QXKCX64YamudwE7YMbyuNyWRvzR9T2nkXX4c+sWryTebLMkmrB9i53VisPQf3JF
 BIyGxZCD
 m8sBctb5MiFcTBrlmWsR9vnfDw9fw9Ml74QsFEp+BC0OueXweG52N+PgMiUJ5MnohPDRAG9WHX+Uo7O8o+9ywmD2AXR8IjR0wLzpQhF5w94zNjuttOK0xJpUwaL6t/LWoes2jCsa/oPeH6WFqZ1b0GrTaZChUmIFsESEKveyXQye5Hjf3SrD/1VZ4lZKJFlegN8V81zzIgvyEtE3hmkwEQc7ulpyBycCX5c70f34FyFyBghGsA/8OkR9ABpFkhqrLLpOZEVsFFPUGC/NyJ/dotpff83sa8gHLTHyGEwgvK/2RqEh88vc82C2QNWpYH/XREDnLOSuP1/hrEGntlyLgm6D4c0jymOFFssNXLkdntcG/3rpcjcsH2lXNunzM7pAhA6TON9jneGSbGMLuzY49FVDtUIMyedeld+gAY8eGwiwbP4K+WScsbRc7YxOWoUk8DTadSyDwO1Awl4NTbOeoeZ/7Ea04bPJIIHYWL+rrwQB7YN5a1p68qylOziWrEGAaXJltblp+z5B2QikIkOdhRB6W/FwOPyqDjna7m+l01b4JGcggPcU1DXb8pw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The restore kernel can use free page frames as scratch memory. Their
contents are not saved in the hibernation image, but their struct page
entries are. Preserving PG_zeroed would therefore make the restored
allocator think the modified pages are zero.

Clear PG_zeroed alongside PG_reported in mark_free_pages().

Assisted-by: LLM
Fixes: 9be4649ee477a ("mm: add PG_zeroed page flag and buddy merge tracking")
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 kernel/power/snapshot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 2b32d882da5c4..15e308cd3e9af 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1278,6 +1278,7 @@ static void mark_free_pages(struct zone *zone)
 			 * Free page contents are not preserved across hibernation.
 			 */
 			ClearPageReported(page);
+			ClearPageZeroed(page);
 
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
-- 
MST


