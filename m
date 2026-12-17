Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03CE8606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tK4UnqbO
Received: by kanga.kvack.org (Postfix)
	id EEDA76B05B1; Thu, 17 Dec 2026 00:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E76676B05B2; Thu, 17 Dec 2026 00:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D16D56B05B3; Thu, 17 Dec 2026 00:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6367C6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:27:32 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E8D72401DD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:27:31 +0000 (UTC)
X-FDA: 85552342302.25.25376A1
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf28.hostedemail.com (Postfix) with ESMTP id 155F0C0005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:27:29 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tK4UnqbO;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797485250;
	b=Q4JPAbDcP7wNuvURTyc1FFT7iOM6b1DX8P+gkEfEW55FM4PEsz1wMSVnH74vcWukHsYKAV
	HE6H4fo+/1GFMGgYpwTW2qwtKm+lWJYHgYqzEnWDYbNqfV+SAjB+k05dz8cVMBmg+uh2tO
	Fk0YQrJ0J4lDmx5Drfot6T0bnLhV/Qw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797485250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
	b=rK0DdC5h65UqOrLK+J6nc75lvrtTg1P/ehbqeqswK/tX5WJPDJswhkMxZ8gQUsrkp4ZiDV
	u4lmPJJxpDWqBJvo4nzDRou+wbacIp0bn4D3KRPjjANRJxz1I+QtPBi+AVfvuv0ZFy972i
	ihelXLl6lW+nxpxfEttIMxgu4sjtNoQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tK4UnqbO;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c95320a9fso50167685a.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797485249; x=1798090049; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
        b=tK4UnqbOD88DnvMFBXJ664XQADKG+d+oZGzcMfvYEBkCw1+Ik1BcOaUNS92aWasWTC
         brtci16r7M7AZ8OYHyGEtHKHyUkJRPPjYe6F4POusFzQ705FPs6n3C8UJxA2FFVhJeIs
         x9OR+se8R66Fju+kdmqlFbHZxbLbcq13Bz5EvjlsIHn78ovf8PNE0ts2wPLGmBPm8+nE
         MZdcWy7NIkqmo/R+oeWtp5k87+vaAvwIXdo85vyk/NIdDiwKzIreuG3F8m5k13w8nOrb
         nBqBaqmrhLehy1qOM9DiCaWka8stuiPEVWNn8Bbz1Z7Xg+TFofFQ6wmqHcK4mRAa8dZ9
         SxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485249; x=1798090049;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
        b=hhD8j2fe085SfyqPTc28rxVrrZ+/KOF1k5P5qVlr3PeseCRiZvgkoe6n/8azs1wcVG
         l5aw8PHkQautSGFns2t1xXJCzzFjQ50RVhSXGOJByPDYB1Cg1bkUn4ZAXHou7mHukmXD
         pRTTEcgcFnwgHR/dfXdlM5jOczhQUCVkx1vZDbI3w7sluUWIVzC/Cj9U/aYoGpNJmfl9
         4/sQht943GJTTCu64OcVRwxt4x9gdtHTzsKKpz2h5Dc/ej5vQsa04dvtQW4M4LEjdWpN
         28OHY8n9mW/fBICjCPpLun1zZVWC9p1wy1Q69TAuROafTqjjcccf9jMBeU1N7qjw+gqf
         zjiw==
X-Forwarded-Encrypted: i=1; AL+hErEE1qvyqh+ypQv2/Obgj7hEAOjKTd8dv/ZlCJpS/evTYSbJkNbQ9XapBtGhXwtly2utDeFyhwkzng==@kvack.org
X-Gm-Message-State: AB4q+uEFFr5CwA4/X4gViVXa/nrQGys6oSy1iLb0WgDOFDhWHKU7Yp5i
	vlsscKllLyzGFR1/JH+vwXIjkMu2hauxRZqCA/7M1eANejnaypWQKQvpXq/fOFB2Xj8=
X-Gm-Gg: AZFdTZd4aErRK6DjX6c2N5MOAJiPdnmgepK5Ai730jHGSUqn8M0oLzRtxw4uGsOkG7P
	L/ZZ81qgSz/tDjcqqdBqUoQg1je98xqNEz0gXcMJAV2LSFZp6PdSeb4hltDelYhftPV003sE7vM
	nQcEoC3snJYqnn1259LX3ESvqnxZwPzuQZiJwLDa+lF0N4tCpLdP72AdcvH+qCtIaUefkfZJnn0
	B+kQWBeCnrA/pvXRlR/w7BNwDQroKYZC0QqRSUM/yzhKkKoSahCqgrIlTFluck3j08OY6BdYKSN
	Kdh0beYyXhGyVWlSWJoHasTEEtrZ4a885XSUyTTZBqHuWjDxzGLuQoE2/1ig13DnnH2lqE4pYWB
	wDXvKJf9LqcRDZDUDBOXZ0CeAkPNryK2Dja7kvLMKvHkYCMqw7TlxhBVS7OLuMWG29bctdGlg0j
	TVjHaUliKSmPuH9avsS5F1TgwB2m2uVsoF3eaf6ktRB6GvkZ4wIISRKWR1ffXnrhKxrp6kfJHwz
	lqJGya61EzOazp9oANNLL9ck7cYiFyrbDdUBvbujYE39jSTsweAGfR+hsO4CzhRsfbOSsq0/Gxl
	cQh6+Km7Qbuz7M+OudpGQ/gzA/nz8qRXHUByZRD7ngiNLVD++le1sZqmL03eFbKIIxN1WvVRjB9
	w4QtPz4wO5kla2mbxG2H8zB2Zyw6pQggDi2Dkv7G70NC36pbH
X-Received: by 2002:a05:620a:2888:b0:93e:9292:1b96 with SMTP id af79cd13be357-94f0f3281d3mr134864085a.3.1797485249286;
        Wed, 16 Dec 2026 21:27:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd3c9sm35661856d6.22.2026.12.16.21.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:27:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:27:27 -0500
Message-Id: <179748524767.2329398.3161392343075495502.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 155F0C0005
X-Stat-Signature: yprpnsc9xw6nmh6qi5qg9r9jxu8uxjcw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797485249-947858
X-HE-Meta: U2FsdGVkX19vrWTAnXzVzCYS5eJ0DHOKf5ZipHdahfUMRPb3HxkiApZaBfBgreJmXJkGl31h9mI63emgDym9nUL5SxtW3grQzGCS8IZ0ND5xWEV0AVRaxpVuvyDA9QnMzHrKuG3lbFEzeiGw3lHIk0R1Y/BT2m1C17xbBc1/+pXWp/pxIEJLspqGEIVTw4WdyM4UgbG6bMQ6SY8uEBv7EalO1ZTd3n6ANQi8Gn5493QKjHXmuxPIhe0l/c29bhki1XpJ0HyockwlVt08KOvkPDgmnkm2+37gLW7O027s3OpSw5CKXEexNNLR1maUBU2MP+4Q6ZWaMWEQO49eGM5YM1ZbPj84erwOno7IteuW04P1WJXU33j5NOhr/AYwOhSWgfML8hX75O/fs/NfFtR5sBS5766/PxaxiF5+qSAxxeGs48oantDWunXAFUsqTOn2+/a17K3ViAbBubfq++AAu/7YEQnlf55XpVNUYez9uVJQtXLFz9Vbd5VsAIR+YuLSdFiJ9U4c/WmvG87ZrrPD9izAYxsP8a0yTgFbLJyaZq3wE9AEUDmbeRpZaQn/SvI4OCOlvPrnBttk3k9JpUQXIAfGYCnH0deGeUu4KDd2JAiDxF2F976GNN3Go9Aescwetvvp5gFQMby2UFgtt0HCt6fqwamqI3LEHXGGSGA0TXtvrKVsV1IpjvpKssdzqi1ShSmlk8q6bDJZ2vWXvaauXjDyTpqvEBNTJjau0ztuRo2DPNAUwSKI4tIWTt5ym6nA1B+ROh+AGML4demGj79e102vAm1GHI1hXYTbkmy3l2Dv1zYaemgAfNjx0BtjlGRc/j6se1IeivFCExekKyaRMdKcQEzR/PrWoVCkNR0mTN5d4ZxfMLsXF0uAYd88vEAxJI/8zpD3WDyjQNmqOBGD7pCsMTxZLM+lymKaw18XOCYMInfGNFagj+Agkd0ZMH1IMtOjY5Wz4/6f706+7/j
 ogJZwQxN
 c6go16kB5+vf03H25Q41U2S83QVYMwqu+fBp30pd99puqoTZSiLJvJwy+WQrxn5K/d+RYHhpXWl5jU1851JtxpKhpzqLGGgz3TL6A7WiIx6SU81hj/8BgmtSCAWImOcDiJAkcR1RYA499gsIWeu+DR7oeHa7/BlfoXh0jR0tv+fgOYQW1PFkeeISpraxzU1IF3hhIdn16DrFqcxrqapIcCWLS4Rdnqx5gCQEjYoh/nCRpwYZ1i4ls6GmXwvIJLiWtFhru0ZDezTGk7Qy1gvZ445U8VWBYkOYhAs9cDYUK3YQQ2u3oUhc771CNx4zEOoNnSmt4FU2zGEdyNzWrQihuWTKZg4THRoQS17nYqlMzH08rSOKBfefAcJXGkpFWW8Dj5sHyITw23FfZrl4yreAaUGemEyQDzZ+EzO1OFkpq3Z/vEtI6lvQwa411qUuV6ER0+H8qV8ldi0qr6RGXPhwGLVwbFgL/1Jb4sL3ocK2FdQQrtS62FDK3mzGi9vfnsY2Bn2SapPulalFMlePwo80xh1YbZ8rd1Rdo3oc3THC98ZnO31CKVONySHp3WlVZAJLTiUfS+V01jiCBDDGh5BABgj3V/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> With merge_across_nodes disabled, stable_tree_search() inserts the stable
> node of a KSM folio that was migrated to another NUMA node into the
> stable tree of the new node.
> 
> If it finds an identical KSM folio and the migrated folio is mapped at
> most once, it returns that KSM folio, so the caller will try merging
> the migrated folio into it.
> 
> However, that never worked as intended: try_to_merge_one_page() always
> fails for a KSM folio, because it has no anon_vma. While that wouldn't
> be the end of the world, cmp_and_merge_page() already removed the rmap_item
> from our stable node.
> 
> Consequently, the folio stays mapped without the stable node tracking
> it, so rmap walks no longer find the mapping; it can no longer get
> reclaimed, migrated, ... Further, the KSM statistics will be imprecise.
> 
> Reproduce in a VM with two NUMA nodes: merge two identical folios on node
> 0 and two on node 1, zap one of the mappings on node 1 and migrate the
> remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
> it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
> fails.
> 
> Let's fix it by always adding the stable node of a migrated KSM folio to
> the chain, like we already do if it is mapped more than once.
> 
> This has low urgency, but let's CC stable.
> 
> Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


bit of cleanup below, but 

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

>  		else {
>  			if (page_node) {
... snip ...
> -				if (folio_mapcount(folio) > 1)
> -					goto chain_append;
> +				goto chain_append;
>  			}

since `goto chain_append` is unconditional now, this kills two
checks in the later `replace:` label.

basically if you make it to replace: now, page_node is always
NULL.  It's a bit non-obviously because of the out: guarding the exit

tl;dr: i think you can delete more code here

diff --git a/mm/ksm.c b/mm/ksm.c
index d24b129932bf..3b211e58bba5 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2004,36 +2004,12 @@ static struct folio *stable_tree_search(struct page *page)
                VM_BUG_ON(is_stable_node_chain(stable_node_dup));
                VM_BUG_ON(is_stable_node_dup(stable_node_dup));
                /* there is no chain */
-               if (page_node) {
-                       VM_BUG_ON(page_node->head != &migrate_nodes);
-                       list_del(&page_node->list);
-                       DO_NUMA(page_node->nid = nid);
-                       rb_replace_node(&stable_node_dup->node,
-                                       &page_node->node,
-                                       root);
-                       if (is_page_sharing_candidate(page_node))
-                               folio_get(folio);
-                       else
-                               folio = NULL;
-               } else {
-                       rb_erase(&stable_node_dup->node, root);
-                       folio = NULL;
-               }
+               rb_erase(&stable_node_dup->node, root);
+               folio = NULL;
        } else {
                VM_BUG_ON(!is_stable_node_chain(stable_node));
                __stable_node_dup_del(stable_node_dup);
-               if (page_node) {
-                       VM_BUG_ON(page_node->head != &migrate_nodes);
-                       list_del(&page_node->list);
-                       DO_NUMA(page_node->nid = nid);
-                       stable_node_chain_add_dup(page_node, stable_node);
-                       if (is_page_sharing_candidate(page_node))
-                               folio_get(folio);
-                       else
-                               folio = NULL;
-               } else {
-                       folio = NULL;
-               }
+               folio = NULL;
        }
        stable_node_dup->head = &migrate_nodes;
        list_add(&stable_node_dup->list, stable_node_dup->head);

-- 
Gregory Price (Meta) <gourry@gourry.net>

