Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5BB6606A68C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jqBjgnLa
Received: by kanga.kvack.org (Postfix)
	id D53776B05B4; Thu, 17 Dec 2026 03:46:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D29616B05B5; Thu, 17 Dec 2026 03:46:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C168B6B05B7; Thu, 17 Dec 2026 03:46:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9B4DF6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:46:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2640EC025D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:46:31 +0000 (UTC)
X-FDA: 85552843782.13.90B5413
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3D49C180003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:46:29 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=jqBjgnLa;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497189;
	b=HiRvJDytDO+iJ0Qb/ppQgdcR70npB0XB5Lze1g3rf4cBWrQzGPX35sYv67141Emkvf+7C/
	owp8Krvzs0CFNp3XmMDKpd0OLgnaG9JBQ8KOzLXPRqzsgw15OjylpNNyMxznJbKhLjncoT
	ahDoRwWJPySkOQPTh0e7ad1eOOr5cNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
	b=UPF9XVPQAUugb9cI3g0I9hXUioBkv2X3T2eHFmTwoSgdQS29Ea3rchqBsUOXo1QbO8l8hb
	mFU6DFZEksTWlMk3nsG0BAzWgpIV3jiwQwn3sUImHN7eGfHAXTYYj5+jqjscuKRE2NUJE3
	YUuYK/BwiarWg5gIIecvaNNvzfaTKIQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=jqBjgnLa;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ece5e9717so6867851cf.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497188; x=1798101988; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=jqBjgnLa01+btWQaQ8d1VBel9GjL+tBFwvMh9bpDQCbFYTyUY/QbD5LdzfdNOMiLfL
         tf42d005fPH+uU8VNbv/+QRJu7ccxX+AMmHuYby8l3bX1XhGdWZP/294IWfW9FfiVc2v
         TnnqeKM+5x9bJ2vukUugV8qcPrDevEElhCZZ87zS9MsgJSPRjaxT7Rflt6kQkVaWN23M
         QMRDix3YhL7fOEaF6iJdBwggfwDQpINOBOJPwWdQG3TQFQXJPT7ohAPTNnddWWLvHbsN
         ATh6Yi6d+ax1N1wW17bnV5+7G43NJzefk7VSxvRvDKxpYi7qe4dH655urt6F3+2Vw5eQ
         zQDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497188; x=1798101988;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=YNvmDVkw9J8gC2Fxt5cbK5kXvZIRVnajDDYkyDC9fPnKm9WYBtasLKlgcHhQ3XMBX0
         mzEO+TdoXmQJduscCBz7vpiTVEoDYehoS95HRZsUe8Mwhy338Vkmt6arhqnrZDqmpUeK
         GGC4JoVfkR7uCPe3J3i6E5aHrVh9XfSB0ifT/BoZMnhRwc2hQyqbDO6WYqtEB27UUM8H
         mRig3COV4rohTz1khrigcjz8QXXTc3AJlmvNhnE+XkzPvwjJsw3N5NdPcil7exTFfKPF
         AL6JLE/dS1RvOc4qZddsjBB+b+i7z4UnSPoIKtS4o/I6m6kQBWpFQsqkVRuN8J16VQyP
         1dnA==
X-Forwarded-Encrypted: i=1; AL+hErHUVUsDs7dkB8xkE6Z/Ko7eRXStd4Go4NOTsWwV3ZbDanUw7oxzaBU1oqm/blwF6/XSuTTFecRNPg==@kvack.org
X-Gm-Message-State: AB4q+uHQbF45yOK3QwK2ZPySjkXobvY+e9M40JfyaTVAyExlRRtysC3d
	noq0ogHGyvv/+e6zxxZ3blVgOI5XRV4qnnzINRD/0/GwYDyiUEV0Fcrcx/CM2nb3N/g=
X-Gm-Gg: AZFdTZfPLat4VGSmYB3ZkDX2oWTtBuCabAS0OlVmxn2uqUP796Ap0L9G0p9mm6EMp1S
	TE+ykeQo8gELAelzU7z1ohav5gzEDv4H9m/plWxF9/fF+meWkUGosl7pJ6kwUgYgApgYlWPZcgz
	ghaPu1eBq89e1WtxGHH40226KvSH4qqiHMH+VClFhUX7Cn9cMqvZykUbmkAhOSbeld21UDd+eEL
	LtisxCVZ/GXe0iw3rinYWEFhTopTNQII74rFKfC2jfcCjU8yQZ9u8FMdeKqZqCZke4IfBYZZgPc
	ve7rE4+fkMm0A7LOrECcZGe7TDfO4PPvaU0TTZ1Da6Vi7mzoJszkzF9ibKnaMZgNMIq72XmjyGp
	wNM92kbn9UHWmXBrX3DJoNXjDBOeyFQdqaMcl/6EcYO1chYTcxagMdjXBA4dWuFTndIzrE5zGK/
	TY0NxbNGj0gxwvvwrM/DHWg3KEfVh/OU+fsDBsYFL0jU86Oi2tO5JK2fuJQhJX1e9WTe4A0cmNg
	Cysizb7L0T5ehq30h2S1durdmCtUiMpxKgFZrZEy8Ve7U5Q1A1MMdg+3CGFnbIduCM2Xy/Xr0Iu
	o6rjsTA6T9stM2nE92IDypjJd9+G2zJFWKlm/YpiMBIao6xdOIZyqRFWgK9TN4TJ23oYuLB3bPp
	5ltFIL5ePKl5nGM6G/Nze5g/+Mro=
X-Received: by 2002:ac8:5dc7:0:b0:560:48fb:8c8 with SMTP id d75a77b69052e-5605084a67cmr12977431cf.1.1797497188256;
        Thu, 17 Dec 2026 00:46:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm39810261cf.5.2026.12.17.00.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:46:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <179748815160.2329398.14679420506482638529.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
 <179748815160.2329398.14679420506482638529.b4-reply@b4>
Date: Thu, 17 Dec 2026 03:46:26 -0500
Message-Id: <179749718675.2329398.13515338342003952986.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: onba4fi7tintm7x1hnk4agxtf7qe89sk
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3D49C180003
X-HE-Tag: 1797497189-600710
X-HE-Meta: U2FsdGVkX18QvfOGmdTvcu1MY86yby46GljJweb12AewipiRRIzHqfXlg6UKSKBWaQJlt8JLLpt65rtbuwdQEJURtftDUrX1FFuRZ4XHgFFLgY6B76mYXfhRZLAqudfV65tzpjpn4qYfkbqfIKq+1fqqf1PgeWpbZP/Ve0HOMn2BssrUCi+8VP/EoeU9qx2HzEqaFXZSs8L7XkroRyZE5I1aYibRJfn1YDKkQACFSYd0GhCdYNwNzNd8TLakeaeuIzia1TAsPOKv4SCDihIsOfvNIGbfBpM5OqWGYlcCmVa52cABjlMwpaBY0rywOmg9sVCw2+7faFK1Zho6KA9BdS1+raNyT9/k3IxTYSESccM9NokN1DGvtI5Xu2bVyzC5AAcNHuSWxlWnwXzcR9UsaxBqW+Rn8HmUElolcEQUhVmUp1JtWSyd+IzbBJ+OC2ImNefxkBE1qv9WqilSM+SwI2cX3UmM4UzR+Ad24s1IrgYMur0gMh3yiaIanD8Qr5/LGBOQWCavahMhxKFkVft0FveyDl2A1iXzlcAPP2DOOlfXF6RVwqsSe5uwE0IGo2pPoQZ+MkNdLoyc5nOCmYcLxHTHb3TJXTwOFo7jVOGTsJ1mx3R+aR7W9NHtfszqMvjYldaCvCm8zVo9J73gC/CyxbEe8/68606JCXmFuEJyXcil9HX5VO9TOwS68llRbBlFIYqzLBmq5iV9+BAhcc+YchMBaGx7TtOq/SV4VFmPUiqNbH/lEhawSbSQlpsdxvKcYKh3rycWUxibthyi19Pda2s/oVI9X8idXDvb1Fjr/UswycfYznRLT7Ia46kYbApt2VTCxzLOuzdAbpRpZtjITTJDp+xUxzbWAzF9470084FGV8ITDKxDwbwhwcO/dxpzkMQZUKSv0cmwPKPEMIBEu1D1fS7khgo9i/SwaQ+d6WqAUZMEzTfXo4QpVszB217Ctp6iAiydiKOOjqHPLCB
 syfmUHch
 X9tAZQgmWKv3HOZMqArif1KxYtN6b5Dh+uOQ4EnJKmnevRAyhkG0luzByr/X4f65oWbEilGQ7jXQKptg1jc8ktW3iO2ZJ7WEmP3dFjLCFUPP5Srkn0tT0TaDr47AwLBGchM4K/OGY/rQM2qKYZ8bCiDTapSiKpDbavS+5elOT4R9Mp6PEb5Xd35zX7MqOi0alvGOLeLzcCz2MnoeHosiakEMFbqlZfoTXocx9V/MtKHEW0KWc/6RZT1u9fBm59VtTeicg9zA3wDR3KUsPlgZ0ONkrESLSUNo37g6fKCeZH+hcZO64LAaktCmRTExGEXq2UVw6keNlcYxbVdVG1CLIZ0cd+uxjorWieSlP1gZ+p2/6mZR+lmD1Z5ZSF9jKxLDyM9+NTMYPDbjq2zj2J7K7VlPQ0JEo/4Y3rIc0mZBTqi/QTwj4LTX+Wk1leU9WywWVlbTUV7IhVDOi4VOR6vMCCV2uyI1UNQPm/DOY5ssb5CC1DPaq/CVr017jvlpimxBaUyQqmcFo2AQcDaR3wc7VDRCEX7Z+jS3rbeADkpG2sSHVT7hc5QJCfNT5Sqw7VKR3/G05rBAnXsN4F6NO2/je1Yo+iQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 01:15 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> > whether it points to a page table, and walk_pte_range() then reads it
> > again to walk that page table.
> > 
> > However, ptdump only excludes page table freeing, not vmalloc clearing a
> > huge PMD and installing a new one. So the PMD can turn from none into a
> > huge mapping in between, and we walk the huge mapping, such as an
> > ioremap'ed PCI BAR, as a PTE table.
> > 
> > Let's fix it by reading the PMD only once when walking kernel page
> > tables, and retrying if it does not point to a page table, like
> > pte_offset_map() does.
> > 
> > This has low urgency, as it requires ptdump racing with vunmap and vmap
> > of huge mappings. No need to CC stable.
> > 
> > Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 

with some nudging, got this one tested as well.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

