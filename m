Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E702606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYhEQL5K
Received: by kanga.kvack.org (Postfix)
	id 36DF66B0614; Tue,  1 Dec 2026 14:33:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31E906B066A; Tue,  1 Dec 2026 14:33:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E5876B066B; Tue,  1 Dec 2026 14:33:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA4346B0614
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:33:12 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 421CFC1065
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:33:12 +0000 (UTC)
X-FDA: 85496412624.23.FEDEBB8
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5AAAC120008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:33:10 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jYhEQL5K;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796153590;
	b=aOgY3sl7XdbzW1djsH748Gyic72K3F6rnaoEoE1OZ4OWz1k11sguHMSFC1nkwsP7+VVvgg
	zYKycV1Wx5xaMMPbUPZ7+S7izq4tCCHGIxAn2eT8PlOz4ZphHla888zTtj7ssSVTJmhQe+
	Z4jrz7UoRfB6AB6pZVb7UwsyaM07Rgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796153590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HDgi4mPj/alRqoYS8Zhbj4pV9FCTOWGJ4zu3DXZD5Sw=;
	b=5HznJ5xaSwGcIfjPOejPQOcTn9quW0GRiD7xyUjv3ACyYN+ctkEisvpX/W984Y8qrzojgA
	akbEniTaTaqtzyqTT02a0NP6dVaMiZa3L5TaLq4p1NbwdlJbNOw9vFzbwHSeXGP46hNDpT
	09L3BmIkXRLL5Q2pMgQuOFmoeVrhrgY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jYhEQL5K;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso3845614fac.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153589; x=1796758389; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HDgi4mPj/alRqoYS8Zhbj4pV9FCTOWGJ4zu3DXZD5Sw=;
        b=jYhEQL5Krp9w8rqi7KIJvQbdVyKgbATW9MVVPPYGBGhU6TrwXt5TzVbEIMYBhQG43p
         6DL/mmh+hRa8st5JfAyJjJedlYLTE2qRrP7gnqah3xY7KHj/VYnPgBIrtpwCrYd4aQ1J
         gc4Jb0JVL5fuASDB4IMKwAepwu/IgfRMW95p4gLDpO2fqRiaJ3eJFMGawVO2+Td8Okps
         u7nqe74SL5KW2nkyTeaC2izOFWMh+nk2RGvgZTS3vW2E/JurXgZOFN7UnMLPsgJzgUl+
         kTZuvY769t2XEYaO9KA3WIsib6wbYpIhJww67q6yDItzLjzw4LG+GLDHOE/PFTuQrVFT
         ZE+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153589; x=1796758389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HDgi4mPj/alRqoYS8Zhbj4pV9FCTOWGJ4zu3DXZD5Sw=;
        b=vGEhjo31cUjer/I86lOoOtjvhSLgqm/Du9bUOFh9hNe9C2wf6x43VcVhk93EPdphVy
         22l7/bijCEDK/z1MLOPI3LojvNf6DC7d+OjhPnOPXxPUTM7q2qCW9liz0Id8jSrhVorG
         SW2RCOSBlVvTrvJ7qId+oASLI8zUPBJskvm9r/aim8VGz+jjLBRm4gVtxR4Tupebef+Q
         Z5PMTkP1MSGNGoYSBz4xy7r2uhTapXLizy5NuqAUfDSNCPfEXDMAs8qtuQmhiEV5jRS5
         GscBwjDyelWQ+c4M95J2v4UXpFudu7Vh9+j8rpZYWAMdkDt8LoVTy/hgYIFwXNgxkoRS
         +fnA==
X-Forwarded-Encrypted: i=1; AL+hErFI/rUwqQWCk3fZmlzLmS0zZEWpn3zoA5b/NgDIhmbM+5C+U8fflZHzibCAs40ulnKABUUB7CbpGA==@kvack.org
X-Gm-Message-State: APuU4Z8O5poKP4jUGZAOcxAUz/hpJMtNEnPE8nJZQsVLiZxSEYDA6F+7
	yWArsDnutmyW19lGlEEQDl0XWli8oNsLeES7zsPxh8GwJ6eHTndHJGjV
X-Gm-Gg: AZFdTZejNgL0/mQ1T56RJjJ7A7ActDqEla0g2cIRf1fep4LsZITwZdYmAPlnDKfAPQv
	rN9eDPofH1yZCCUQoGyQeigQlvtRHE74VBICcN3i10NEqhK0X7Kue3w8S1GXKTieOHcYnoAvaZm
	UW5QiDfUyn+oVKj0WDv3Su4o2ti0w5AHIeRilLvDkzBQy4Vgqk1gFFxiQcuLFIEJ7tk83IaXzRA
	2BtltDfge1FiVN//m0+HfYtlTy9c/IpLWbbZ79+g1ifnhTBDuStjoxNbmkaEmWaDFzPEhc+AuqQ
	t8NE61wDbTSgn1xeYqd6T4OAYamiLN8A5eQ9E4xW/8zaHtQuNS/9g+POLxYoABpRPoK+ToBLFg0
	0A4ssN4M+K1ZzocE3HISblP7EB6YV6eqQE8NkSJz639rHO8Nx8VraL+PW3Kud+Hh7KEPAVINYwe
	J/3KAv2LIpbPJSBMlytHIZpXTJUMhDpFz5T7gGajpIsSERtLhLouCkzIDavyYx5cEa3eqmUZbPz
	ouAssxhWD3LnxwQpztYkPyu1Hw6McdGIb/q3KeAPkzY0j/I7zHnF9w31jpfiJvFVK42SxGIT2cc
	Geu2jsIk67CPmxtZh02MVzxqAr67GuOYRQwBmiokbsHEHbJ1m1h40dqeYF8=
X-Received: by 2002:a05:6870:712e:b0:49c:8cd1:d293 with SMTP id 586e51a60fabf-4bc7ce7a9afmr32402467fac.1.1796153589354;
        Tue, 01 Dec 2026 11:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm32215229fac.1.2026.12.01.11.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:33:09 -0800 (PST)
Date: Tue, 1 Dec 2026 11:33:08 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <20261201193049.294531-4-joshua.hahnjy@gmail.com>
Mail-Followup-To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5AAAC120008
X-Stat-Signature: 5jindnwbuf88jin3zkeszj8811y5ui51
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796153590-568079
X-HE-Meta: U2FsdGVkX1811praaep9eQrWxWZggQJ58FKSJMuGNeDMyIa+gH3fmV43Uwc+1aLZwxt180ju1GMBkvTMN97sswes94gwyv1azD4Hy/SYpBhb15DWP/ZZp8enkflYo+CddbFSWbtQM0whAiFkuGzZD7btm1VpfbOlF/6Tsh3sS17pRQ+ZDELhQ8PXquOsAVEFGNT7Ugqb9LnzEUccJGnu2UuhVYujDQ0Elf+ILplLLSnk7AhitP28KIXNh2XdaOK6UewG/cnzukV29HhD50Z/6onXqTtu0azuplCYKnUob4mQDjNfBe/HruiO9MzHSE/LIkXrPq/SOXEEChk9ylbd10z0iEPSDObqm/eDGDl8VqjAor1F0dOe6VCOUu2qxyH0r0pkKKB9a1JsS6R7jmXhAt2SXb9hsAFwXxt8j8OM7Ddb+FrJP1WzubqrTdOXhZWm+DX7x+v2SNhLWH2W9JVPbkAJpnb73MQZELcq4EQ7vltO/LqXV7BHkUBd8+LJWfOszvAGl06MT4IhpydQ6f/YC4FsAAtUcy+lHHEmmOQzBtAu+wUXx02SdFbhuF9Pqf76HluqOPlyDfEtbolpXiBxzx5sBcw7O8iSLv2Kzqf7lZTRfPj2S8HzX53qr5Cg3WSdqAfpOYipdlnzaGBJ46wo+fRbBeQuRB9/CSEamX/8JFkQZehzKJZ+mzdkso5xZLy9l2djGOaKs5SIgkyN3sk6KpZfA9EwhJw526thPpg+UzMUWF+B5Sq1mQAtdStC/fvP8WyDlDnFj1Nqc4/iqd2vSYVG2eyHGza4oeLcqQP/jKVXsvs8QDiAo86CNk6gr4fg+JkvGiFzQxdD1JVPnbjTqYwdK4D3u9Z1eNgmeGqE9GyZXFy1q6n6gAc9FsQKGEKES0bdd2mAU51BPkoag23pbERSn3CTj5BGJaEURQpRdpSAoq5I0h3rXIEVPKmVIlMa6825wVFgbR5tsVnRvPw
 GjRKWUrq
 cuwrs+yOg6++XUijl8N0P0Q59gQdIh/0rwUW1WOx/X8Q+X9b64ECLNIqmitEbObE561WjiXwqlutQ+tbR3CVnfsNOluw7aIAoy4XhJkhWRLc2EOq7xGDCgKPGOcIgmV1CWYdYeRpJmgVoKgl+ad2JPb8N2VGWMxjIThcuBl5s5Ofd6TvyCBZ+9CBTDcy2z/QVq8j9JyZkxt5uwjKIxx8dBvi7VK75E7eQfDGfiuwPs3mFW/a0o8OeXRYoeynDVMc1vz0xaJk7Ky3hIgv6zqLJpz/lLfhC9mHlPBCDGTXmpecNVg+NUZ47XJjrFml/6wxMhqeaI1/Si+TGdak/WKvCpTHUznI8/hRJ5eaPj2zvjHOg/NPoLTzWe++ww5FUwVyx8aj6S2rIGTxQOgyJO+uCY3d3FPaz73OW6gM4YHtBrsBpT+XOFlvrQASWZnh7KpaCZyisp0cFdm+H380lCPn/QeXInDNfYwBOOvU09Kbh78CIdAylaqJCi73IyN+ZbK5feX4MVMFCFE0uFWPUqNWZe0PTXsGz6VYXSvv4kNpo+7aU9PeITFlQzu8+K0d8kOZVuaXY+ggPL2AA+ZeFGb6xZLi6CEZJda/gwVGA44PAREUqV/hy6UU5vAD4ZRvqLd9AcWL59BUD/eRn5PwQiN0Tuxn8dQo/oeB4mp00zCxU+7prvgrByBz8x3Gzuqy01aw4rDvIgZCa+QQAGD+Gg5Iym38TpjrW1CNfAJT53XKkEJy5um+iYVR+9PqlyXtE3Pot7/eEOMkdhMbiGm0eZiQcPAOgBLBkZ0TMkmQcKB/yGJ10rjjRlx99Zrg4EVkL8WIsZ9qIuOCzSH+nSQJf8z1IfY7xUFxNqTtcQ/8LVdg01JfnueMIt6N107FrkN7dAoYeK76OM2sY9Lw+v/uln5fhxudaEzoF3tvu7BaQMfmeOvHZZv/uqTtQDdwIgiw5LddAQ7txFqoJzU+wVgzPfkUPtF/kN7FI
 aQY/hAOC
 jmQ/RrrO0Mu7D7VRw4PwJntCOf09J0nZln+/hYbtIfs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 282 series touched the migration entry, drawing
> 1,328 replies (182 series, 772 replies over the past 6 months).
> 
> Byungchul Park - no replies.
> Joshua Hahn - 5 replies.
> Matthew Brost - 23 replies, 3 over the past 6 months.
> 
> Remove all three as reviewers.

Hi Lorenzo,

Yeah, I think I was definitely not reviewing as many migration patches.
I've definitely been more active in the numa placement section
(migration and numa placement used to be one entry) so this makes sense.

Thanks! I hope you have a great day,
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e5163bfcc858..64d95ecca4a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17644,9 +17644,6 @@ F:	mm/workingset.c
>  MEMORY MANAGEMENT - MIGRATION
>  M:	David Hildenbrand <david@kernel.org>
>  R:	Zi Yan <ziy@nvidia.com>
> -R:	Matthew Brost <matthew.brost@intel.com>
> -R:	Joshua Hahn <joshua.hahnjy@gmail.com>
> -R:	Byungchul Park <byungchul@sk.com>
>  R:	Gregory Price <gourry@gourry.net>
>  R:	Ying Huang <ying.huang@linux.alibaba.com>
>  R:	Alistair Popple <apopple@nvidia.com>
> 
> -- 
> 2.56.1
> 

