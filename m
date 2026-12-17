Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3ACB606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qt+Cvrik
Received: by kanga.kvack.org (Postfix)
	id 073756B05B6; Thu, 17 Dec 2026 04:48:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3F766B05B7; Thu, 17 Dec 2026 04:48:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE01F6B05B8; Thu, 17 Dec 2026 04:48:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 57D3D6B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:48:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6141C1C28B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:15 +0000 (UTC)
X-FDA: 85552999350.03.9D7BE39
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf24.hostedemail.com (Postfix) with ESMTP id 746C4180013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:13 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qt+Cvrik;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797500893;
	b=Txxmk6oYaYmllgNLgqo1nO5q7Fp3NyEIQciCJwe35pgR16stUJ9pbdWuPFEMqaQQqcLLtY
	P711whgSK9D05pIIxTPPQRkpmbmWUdEFAxqSRhA3//mc9V6GIgUjQrCVu/Fe4G8YM2RA1W
	Bau4apZaW+PZPdo/TDOENNTaJmwqh24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797500893;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
	b=qcdjRwNbobJEXKU9dVYE4hnx5ssABp6IvAwYVsscWFrko0nag23wJB6PDP4Xi20ir7wp96
	5cglGDK6Q1wkN7Rw2BfQ2GOvQhIONGwj8mHyP8KoMMbz887BZNI2LQkdQ2iI4yiVJGOddP
	NHOBorKInu2JhR74vWLHor0khElHnxw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qt+Cvrik;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec2361c706so245118f8f.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500892; x=1798105692; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=qt+Cvrikjm0O2eWA4E0Ioh500SPFLi/n0znVGpZCdP2NnjZcakTZFSMqIdgcthH3pb
         Tg5THfWzpiDpPA9A34GRUhbV4o5kuzFvxI1UNeaTc7hpgdJCsDkuxCNDlBttZywAlU03
         sRuqtXHqalS8PrEMI66JLFvmchLUmVYmsK6qG5zh3FTpymvHnDrTyNRR9rB+cuPCyT6j
         BSihKQ/jFhGzgI6PN5nZyz7G+lczQUx2knTcrqAz0v0GpjHlr8ApB/Noz3bvYefYHLLT
         VauwHRaqODAwt/NI81qtzVvyZuOpwcPPgzkUvDKrTU+jszUjCu4Ei/G2xB46YtWjRtwN
         zStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500892; x=1798105692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=NVMToAZe2ZnbzIlpk4AS87otExngh4IEhhbMr6MlcrXoLDpajakOEaTpk2UbnIeEfx
         kh/sniI+QNaG1mEwYb9ApAN41uHW2jdEgBgPsfHd7pr8kGPrid40qjOoes2tjGtZK1up
         LpM/d7TifWVIhcb1Z06hzXsyUUR9cggNIxH/MRx2jjhP5WpnN8d2RUGNUwSHj7bYGXLr
         ztVDqnNkXhOHfGN1XIYkTH4Ry8upoo/Ti3LJN5RwIsBWzqS5K2L/EyUnGwQ2ALXwgNqr
         QIbJezU6U8XAydEkPHNI9mvKQKkd90kMCUTcIHNOFFIvzHAPAnRliZp+gP5nPB0VvK5X
         SmOw==
X-Gm-Message-State: AB4q+uHkTtlruJ98n94WQWZWJ+sNzuG1VhPERUjdJByrdZ8+cVS2UUiV
	OgjzDBIQEyLOhH+dC9VIxBquNHatvwKZNqgdLF2kO+R6QvmhBlp2QO+v
X-Gm-Gg: AZFdTZf/TKULnv5i2Nk4jnwczTcQp2DIaxCPkBezch4NvXO5rXqaOVQCIK356d3EcvK
	GItOfRVZkzrmSZzPogjKmfZQ+LIfe9yXR51ni3sdrf6wyFTj+p3x88+/1XOl24OO4RunhILMPti
	Z1xMdTW19KoTGcWwNyClZcoaaNkrTK8wpcQqR0yRFU0TCkQxx6NYKJEmdMbJSzC6saUYl5n78eR
	w11mO4YtWF+APZVshJrBrnJQOVbPwV7bmn/UlmnLQxjF0u1y5HlR4lt/ckKF8/CkaT2+DJ/kL+x
	lcb+je6Z1jCUuwoGAeu11h4fwZojpRGUKczW3nZwA6K3RDVf7wTeoYa1azydUV5Xdrm22Sn90NE
	lSa1Vo7q8nuy7JOAn/TLzUvmVyG+S2/7XFh2Ari5ENn/sQNonjPXFC3OibdR2pDo+zzUFXoD23e
	jkIza2BcjVj8U1KbW6X8yE873ndhk43+rBONFlzguM+OIiHobCLnT9EichQF6X72VojquNYBS2R
	J8gFK3Qpnj7F4MFoShZDA7S2MV7uL089UnVzASq+Ly/kEbgm884Mdag6jsAbNesPW/UxUN2w5rl
	RxhaAW3sza8WKfaOZOxYNhjcw3jufnEvTfJ1m7ITltW1cPer3I2GbfeenMYvY2U=
X-Received: by 2002:a5d:5f46:0:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4ec1a883b98mr2652744f8f.4.1797500891647;
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm11602596f8f.33.2026.12.17.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Message-ID: <766c8e00-d913-4d2e-b702-7105e75859d5@gmail.com>
Date: Thu, 17 Dec 2026 10:48:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 746C4180013
X-Rspam-User:
X-Stat-Signature: 99k695x6m6z9apcqkn6oweads5yc861w
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797500893-322684
X-HE-Meta: U2FsdGVkX19xlp68MndAQnrli51OihZSCKuAKWnlIRh9AHH9jUvTfnZtwGyADJ2nt1fCNUIAIF0h95m11X/KjyVjSmdrfdRZDqpV7zxBZ4/Sk7c9AstNBCLNGqZQlce8ZoxZwT9WAfAh7Nk6GoW7+PswgExOpynOmTZlEGxmoGqZ9IUFE82Yu1ODEuNqxJPB/fCUL9yRC1/qdLtHB0kQrA8MLTeW76aBzyTFRtoDz1AWw0pqGCWDy016HPsa1pqTiqC96IzgXo1PjTERkJoiyLmISaEOqE0avF6X3C6TQZCZZQq/C/EjJLikxP2OyvB07Bxo0lB7I0vd8GRC8AqiRnELKDwC1SObeguOwvO2s5tPh4WeqS7gc65lyRVr62LTC5iuqrglqzE7otho6hBF0RwJc8IM4eT7/W3DjT9PXCQNCglJtfpNxAz9CHbEmGTQT3z8zf0aJgW+0L91xJuJUGho0Zz1Ck5yp6OHWc3NqHcz8b9CuJmker6hKt5+AwdaoJVVJWYPx6fioek4m1oVJfeL7cJ7BhU2oC+uc1H+cQQywJJW5JJ5sXTSUquUAgbb2NahRPsToAXAawpkRCUZgkPBkow6XvuXQ3qsC0VWTJBhYVznfatnodULljtY8zORj9sop2TcoePkVpSZiOUVIgyK0A/saAAPyRsQ73/Romggmaei26hq2KyYtuSoywNfi9F4WM9uh4Ar7D2BHkcSrJZZSu3jJErDityAhc2cEywYApMs/W01TrEDryuR0F5dNpHDVR4kHUx+SXcbQ+4sMv9F3slGYNuCDYiRXk7GzGGyb6382ysoUSW0C5yQsU/p5YCvYhO+3aesWlNq9q7TC5ns5Zo0RWfNppvx9s7YgED1DNiTNIVRUla6t1cKXqElvwirGO+K+N/ZajZodBf4tOcz73tqSriRf+57CpKOy64t2xWXDsgxBI9QoOKpg4aS77v+IiOk1yqsAUMltiA
 jr+o+mya
 oIOgjdMj12Z+h/Gm5jjowC/HygFqoUv7oS/YGFV5iy9beDKZHKXbDyjuI1PbMrH5k5i/GG2D6fcZwIFesy8ippeBKP8zTIJILv0AZjHalGNyUc+Te/eGseJa5zmdiACCMLwpjncW39lOb8/bM7aJ9CNLj4L0oydesPWxSAblcI6cRmVpvMQZrnon5CAvqOAqIbG4ZC2T0FVHqZ4l69bhPsvZ4gE4JDy9jsgLtJtSHiDO47ZTOQkOA0IDPbKuv8txWWEKHsiPxlsNKPZ0hXLicljHqjZKjKjku7CHUCZYhHekuxkTwsss70b0nLOmsFIhcSdUDjEfORcr9dg8h8lw7QazqOJeddm3v3kY4Ku3kyFXArbdVGXRQN9onmIoAMfaghYq1thk9flaYZVoYMUhyoncXblvW9UyIj1zb5RT5BAyS6eLDDHF7r/I8ei0876VhuuejHw8WayAeTjnyl4aATyzkgEYDfcih2PgvrRyjvWsk64wKZAmv/tgXPpMXeWIoQ6f5nxnoI5fE04OG55Co5ugq996dgl/v2ukZnxU+f/y2g29/P1IHI+eZANOXOYtnkxpBebq3ywQftSRo/letzY1eTvEcwaU1ApcJuVEpFpRHePCoibXfv3ZOe0ACU+ZIitwzYAE45pL9ee/IQA80eFMRHhJCQLTG49gY9n9WUgEUyBeu0/ghrxIM4H+Yu+leiJYzd7G7HcnBP1itvB+099CH44q6rPKDlismTflZkck/93uHqxdZ3vQcPePy1DMPJDGxalDK7Cwa6Z0+hJRALpQIGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

