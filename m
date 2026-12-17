Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CAE1606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fIIpmRu0
Received: by kanga.kvack.org (Postfix)
	id 36A5E6B00EF; Thu, 17 Dec 2026 00:02:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F3336B05B1; Thu, 17 Dec 2026 00:02:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1945B6B05B9; Thu, 17 Dec 2026 00:02:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8ECB86B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:01:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0D12C1C2658
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:01:59 +0000 (UTC)
X-FDA: 85552277958.21.9D0EF32
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1DB95A0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:01:56 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=fIIpmRu0;
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.181 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797483717;
	b=TmdEdqVBHT4ua5CAjeCFHBQUD7qB2gney82jfHaaKv1Uii1Q2X+Mjzp1FYyUP6khYISKY8
	scH3pWq8GI7NggyVx/Iw63zfyVPS6nPgF3JL3mWFR6uE7NuMVKz+zwQrKB7O/6XL8sFudf
	BL7U8T6COHZkqLTzNgv2FytlBJF1c50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797483717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
	b=pXuzERa5P2/4qiz7KxkVHfi0rkB9zpAiA2fdr51pjB8h66UsrkHtK4mjkrxcnRFHeiARIH
	FX4MlB6zerk6ws9Ten3HGOBEEvyIL2e7+EIpVoOKORqyMct+6nwoLEea4r08IyPDBuST6I
	tv5BefrY/4buWcDMTkXKk/ULGds7PQw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=fIIpmRu0;
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.181 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644b28706so5305681cf.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483716; x=1798088516; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=fIIpmRu0nm0WhHV+l9su3tHfbrQaC1jwjKexCK5fkdostyEKwoK2DJwZQNandCb8HM
         RLWvCBogW4Yoeb23eZePwf1Lui3n2TlyX41lwWoBPFadDCUjQoJRBmWwNuuVzYkXpXP+
         HUwU/AOAqXNAMOMOhG/B17daVZ2tOYo58UGH5l+6tLXyx2Ge+9kVxpji71V5GQPNqq7p
         bLtUZ1QQMxRQgmCtu9fk3Orp2zEEYkzUEVmRFiM90cIDdBsOMiK/a20mFnQuzaSuIKEa
         numNKlJMfpB9ScdIhs7VVdPpJN31GPrQMv7C4u424jcSTgqsFbXJqwhNuVUA7aKdGNuG
         PKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483716; x=1798088516;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=wE9YZbm6mvhFCtEnPoA7PbWWIUXXALdL3eK7SyEs+q3/8Y7jNUHcoTZeedH+c5GtsQ
         YBm8VHC/O/WuGxwRaF7nRTshmx8XtwBDTOaGHAhcqFAPX+eQtlBQ6R6jjAMEaTmtia4b
         8mTEfYur3c9r7i3z7oP4htG7HCQXnCrrYg2aWoGJvI6eF9jpzJfBQK+0x6VkfCsKZGnX
         OMsSdav+5OY+7ZA/lq4vSqPCE0mYW5DIkiDrzX/BV6/duPTYN/ynm0pZeVA0K+uLsAhT
         xgk6vITtClnaEwz6Qc2Hn7JFKcVtszYebHTwPJL6hWE0P1bOzPjYZFOhKLPOI/lw2ZoE
         8tTQ==
X-Forwarded-Encrypted: i=1; AL+hErFAjWyQdVpC06dHi3vCSEfxAK6ddHmLfVSpzWSTjJKpr+MQhubrqCoIi2VvJQGvp+1dZZaMYUcr0g==@kvack.org
X-Gm-Message-State: AB4q+uEahQ/3efhJZV0Eva6uCByc2+zU8dObRFElDGVkw9wiSijLyE5g
	ff+J9u7HO01hghaAbcdImzkWrgkADZYk19H0pAEr0624V5LUgExubczdNe+4cmqAZyc=
X-Gm-Gg: AZFdTZcI5MuG10uT1NNl/eY3onx9orKzOBizhak039EcWEGc9K04Driq90mp1T3VM5U
	wO+30VoHu3KER1FqxjXTGpm2k+8DYh5T2+2qiY3XEP+RR9ERJIF+NLuYkpbE1cYpKhCdxeFtTnl
	5kzz3Q6BpCQvMAJWQUn2HNTfPz2KkRygP2JWMYD+GREEIv276hu0w3IzUN+RS90vyaWteyTSa40
	4kkACQalB9CNNFho2xiW/D1VcxKJslItJTWIBat1NSn0TH7uVCA4rXSeCD+O6N9UXBtBsVjnPxk
	lMp++B+6srWia3laRwk4f4NFidJq7RmzUm7pu4J4IAJFrhJhV0ZhEPmCuNKh1yUjKfgS2NUEk9E
	OVTk9r89G1j35/dOUhv9JN/jC7u+D/VTE2AVMKnnR5r0Vl4WP0FWlYZbrs/zx/qBZHbq0aNxpQ4
	8adrFEMoz58slAH08MfRpWf4PvkQi90gfiP3HRILV/dBu9d3jyCRxyzMqANyFJfPU+4P+vAL+QF
	hFPI3yvJPeVFxI7Wm/niSz7aePiqV6CWvkRWp6DZ2gJ8anwrroSAf9SlS7OmdYMJ9lhcHAYbv47
	0LEhBdvZx5G4svOVC5g9eD7PzqpvQmgMjNOyH76HzrZxJS7MjU4XAT5R9d4WgDSRsuPg93yOaBG
	w2zcDrGUx086TrJFhWeqhcSvHItc=
X-Received: by 2002:ac8:650d:0:b0:536:691f:b7a7 with SMTP id d75a77b69052e-56050a346aemr7310651cf.29.1797483716171;
        Wed, 16 Dec 2026 21:01:56 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm36876321cf.16.2026.12.16.21.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:01:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:01:54 -0500
Message-Id: <179748371445.2329398.18221404190271996307.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1DB95A0013
X-Rspam-User:
X-Stat-Signature: 8me5wqxjrzgahf5zeuoirq3rzdqwnhsm
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797483716-234892
X-HE-Meta: U2FsdGVkX1+DC5aDg83kq+ynBCSc2WEA7fxxA8bAXOT+DjX4dQc4o5wbIjHJ5qHh4FnnfgFw9Xk9aTP5jgaYPNDOdIJ9+Xh3DtmjQ1CBQHiKzt7z0SWxwSiB0Bl0HQB9l4gg8ztnp1o2rRUdEhymCMuxS9lEFfZxjAa/rsmPnnNVtuM4vgF+q1c9HczizDaR0qdCWG/wLD+yz7mVqoGmmwWsmkgJ6Ob4dMn/dhBUTaMtmeICyC8bK9iDz7y0Lm1foT5GtVIGCV4sZRhN4YVDhArTXU5UcAgkk65SppVGMbHJpo7crEzf3Up5cYF4yfp1guACtMZp+L6ax+mJdH3zeQog9GPv8stvqNUPVc9cGx9ZRMWtkazj5vFXEUrbhgd+m79q3GwskB/x9hhFAfB92VV3fGSmpsAIcA+VZCke58loA+xxnSEAWTU1n5rJnr7/Y8hhS17UaGh+yY74FtpvSSpZ/uxPn7VA15SWu6Z7wN24OxnedbdzQAYFpp/M/2RYM9yvCIUklyXUkTcOrjesejlOGP1hKhOVY+xDN4l91H9rCS5qsqoigCvyV2PF4FiLu6+Yx7v+IPHu4GJwP7reUOQ+a9k/tc81XSB3jQJxTstFgUprGWSGjrYwJ4p9VXq4poi+p4P7nhRlHANK+tlVWHPdQieLyTKwVHU80tmm/pWYwLjc/6cIxP6ATeceMfQKn6ELjd/RJraiEtJbkXSl3IwG9GK2kIuq/HmNQsxWtdsoxiiGPsidNY2J/X4CAkRhQrNO2WXkQkHC34Mc2BgI4CyejyNnGqoi1rUyeqQrebKK6rODxagSUO6R5M9mlyAICZlXWXQ4/bBzMOTXDdo/AlVN55CaMmN4djz73wTPfM5HHmPqAuOafYsYxuDhhk2Q2YeYBdBndcc49JskrOpeiB+n3GgoGU/lenkuow2jXAmQOAo5asgSseL3tqbAY0p4u1CgMqVMrHrliaUV9Ts
 +leazER3
 HW9252AkRcupcgXYw77QFCMFlQnurQpLjzrklB3l/tjnJQDO7M9/3jOQ7Xkcy3NK8+cLySYBG1TGle+0sT9KZX7+lukjtvHQoCAXHX4clZD+LytdoMQUEZ836mxxy7ZG5tUmCaDULim2gY/hP5CY4yYHMRbsH8xCB9PMPlkz9vgC8DhMcO8piDPXEe4jTjgBT8KZEYueuDuxAx7WLYDQEgckrQWjAOCizr/EFQFMKXDhcMC+0dcPO7A2SeD1CY/PS83P2UdpkI2eooIgkpW7B4WoqC7JIUF73vHZNAUkHNLmJp5P9tT38HOjfm50Vwgzd1ucIMbwJ881DTx3f8x1NA3VFAXLhw7sdQbJwOvtVW+FSMR/yF8YaICDYysevlfFIwoZ+ycePa9+gW9lnVWzyYmcJnKgwNtJrB29BOkuTV7llWameFJLR1NNv/E5or3nHnaPrgQyXsLsW9OjY8wrASnheydP2RiCNNn3MajsTQU2+EWbv02sYpdYb0g8sGuSgVMRclgly90xSjPdgXlhkbmiwDONVFre6sUeC77PztCYsZf2afinrNe9IQ03qFHiIdW28SjLUe9IP3jpP6zjCk67XoSGXl1g0MOCx2jgqsrfXMPxGECQNid2FRb7fnd9a3B9t+L4MB/J/QPQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The page allocator clears the page flags when freeing a page.
> For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
> lowest flag bits when a driver reuses a page.
> 
> Consequently, some flags can survive. Even though ZONE_DEVICE folios
> don't participate in LRU, we can still inherit some flags, for example,
> during migration.
> 
> For example, migration only ever sets PG_swapbacked on the destination
> folio. So if a device folio that was previously an ordinary anonymous folio
> (PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
> swapbacked when migrating it back, and reclaim swaps it out instead
> of dropping it.
> 
> While setting some of these flags on ZONE_DEVICE folios is nonsensical
> and should be cleaned up, let's fix it by just clearing the same flags as
> the page allocator when reusing a page. Note that we have to keep
> PG_reserved set.
> 
> Reproduced with test_hmm by migrating an anonymous page to device
> memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
> device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
> page is swapbacked afterwards.
> 
> This has low urgency, as it only affects device memory. No need to CC
> stable.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated the fix with test_hmm and kpageflags.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

