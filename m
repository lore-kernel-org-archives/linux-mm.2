Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D672606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XeLSe/04
Received: by kanga.kvack.org (Postfix)
	id 26FA16B05B6; Wed, 16 Dec 2026 23:55:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 247056B05B8; Wed, 16 Dec 2026 23:55:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15DE96B05B9; Wed, 16 Dec 2026 23:55:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 969116B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:55:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E2FFC01E5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:55:08 +0000 (UTC)
X-FDA: 85552260696.18.2D81148
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3B7FE40010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:55:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="XeLSe/04";
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797483306;
	b=wN7j10nDuhXUsi1aHvTjJFqPtM/i2EFodtywdARu9dhH5Oqm0fyJnsBXQnStEEos3CJb44
	6mqa9U16VoK44f148uyKYqhkroSAgy6w83wSRtiFPjsz5nkSkMTtZLuFAPHmZJvg+KkG11
	QKDGg7A2XG6E1sTHTDrwe8acFifuTFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797483306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
	b=GlAagVgCbgfoTEMgl4HRJsSV1EsmB6ZXJKXm8cTrlawapNniUoWjGGv/AjJqPA0639xM6e
	hBh0gyBkYoy8J/9xSt/2Rqh+akTCpIgf6sK7R3cORvNEOe3aM+4Pdix/EBTWVmc1T8Ux/H
	iD/vMxC9As0ijWnth/2P9a/cXUMaWV0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="XeLSe/04";
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94965745d92so41859785a.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483305; x=1798088105; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=XeLSe/04yhKlEHhNzC6Tha3NHGJ3N5I/wD7kaD9lrnkppTlaPHP3J29ZwcOy9Q5IQK
         56xcoYLVxQTkmGa+xYZlUwqDMHSR49MeDczZs1U1TnBxEpsGv2RMOXFc9fJcgXaoiRmk
         JpFQ0rWXHqlu4CrXqXHzqRQjYsSYHCowO2ue79wmuji6QSfJk1i3nXj8bv7vp+gYQ4us
         OtLT8lmR3itEHlehgDWZWXouv4hgQ48HxFn6k3jOCtlbO2MQ/q71jM3CZ6TUP54yrXVk
         TIdnHpSdBWS8v2goYNT/Z1i0DI068DTRXf2+5AfCCjaCKyZl7Iq++9pIc5sPa8r/wryL
         LWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483305; x=1798088105;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=K2Ip0O+7xaZWIUpFOVuUJtBu/ysd7AQzL7m6Htgr+MUQt0wgo6+dM6W3CXxM6X0BwK
         0pF/H1sgZ3uECd2DPS61PKPptopHf6gDBH2ITUXkEz1ZjINFxRQ+haISQ3L6V8yfi1Wn
         PcleZT6LA1kwuJji8VNgQakdiai56W4+9KVVyltZHlyk4qhxMk4L0+bO3mqZH8irle1Z
         NllhHppDS2i1CyAYSh7pavwPG4NsqWt4FRLtGjeMS0b/l/JfbWkOPRFUUsDLtRofyP6w
         z47Y2eBo0l/y41dYXYk05jrqc94Y+y20GXTfYqTldCIQ1KF/NghO1EAQbYsYsnoSJqhQ
         MbNw==
X-Forwarded-Encrypted: i=1; AL+hErFRUsdlEp9vgt9zJtcYmuQ688fMyldMeo6wssndyBGYokei4n0mVMdziFowgq+VlCuMe3LCqT08Pw==@kvack.org
X-Gm-Message-State: AB4q+uG0AYWNMVeHkeP1lpP52UtToYZ/O/Iusr96NM7JAiDviHv+lnF3
	rjloeuHQha32iHj2dxG4o/Uj6wvSLEwDs6WyW3B0ASgrlycHklKayWuJ57JEEJfoMmM=
X-Gm-Gg: AZFdTZddGrG4TOChTFU6tU4rUCi6sC0TN130BE4QCWvnJSC8UZ35gfXzLMSevrbgVbz
	s7A+DiVUZu2SUNuu7C8U5nHVX16VpkC5O79SVp5979C0KUYGVokS/nTvH08xnf/Zuu0LI3s61yB
	JLsQNUTQB+TMdifWI875gptUgRPE5GIJndnwKJjkG8DcnQjgECkd5nxw7aR2dUrjqoIom+Z1hr4
	IEd7ZZawWHh17zXOA0TyLk7ZtMpIbMP+mm8mywgwc1OhvaQc/VboQXRfmFROGjaFdXrYgyzbMuh
	ZJtEbz6e12RkEIIooobodS/3TeRKpj6ycLx8fzHWPAdFe23V/jSc/WVLeD/YXiL09mD5nXoz1iX
	dK+mIn0/vChqAbIUNzwpNGnae2uFr5f9LSP0t+QiTBI0+BfOmz+IJUNONy7Z+DhM0i0nDJDqy4M
	MJjaA9QO5qX5uahS93o8Sl1HqOUbaZPzx4AbD7ufk6PusxSdhASRNB70tCsSYkTW5ctofPzTOD3
	IMoR0gDpVCGlby8lu0amcR5+EuPGwZz1QRpwi7McISLnaxFPhhM5o32eW4uvjwy+/Tlc53ag5Fj
	027JwZvo2pci7vqJWu+oTfP3zOusEjJt32wgfzhDfMGRCmxDknUudND2yFvoXI6v/mEeuocKW35
	I16chiQVnZSdt/pubJejs8gKS18ZU5Y9Qt61P0fQjKrD7FpUe
X-Received: by 2002:a05:620a:288d:b0:94c:9063:a9ed with SMTP id af79cd13be357-94f0b74d5acmr111958985a.0.1797483305294;
        Wed, 16 Dec 2026 20:55:05 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10399336d6.37.2026.12.16.20.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:55:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries
 of all processes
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
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:55:03 -0500
Message-Id: <179748330376.2329398.4656512806978071581.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: wqigzt8wm9rpwqexb85r54bhqfkmez59
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3B7FE40010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797483306-373970
X-HE-Meta: U2FsdGVkX1+rs5nRXS4F9XSAiM4zP91VNtaiPZYM7SZhDK0YBFTyEXl66Ej443nQCzf9jIYzorBJfiSakJ67RP3v+1ZwaphBjAbcONOVhhXiSqxojqNltsCOLrvcZY1/ImuowQU86gFMY5J4f5qqXTgR2WhfHBT4xC4RGQBdZSqUmf4JPrPYATvL0A/egZcxmqgiOL4wD4LtMioPGIvU2gKCtJt4uXq65qrnFUK/qRHHKWOSAy9s3YdSLRnHp52Nd6VAh0jnCAEN+ITpncLAKxPGkLyHYybUDNvn2EIWDVmehIGMCnJuEOiweUoNLKSgTwAVo51vFfs+dNHScrNEMySaDPG/6zD62dwgcra5d0YaAvYCYYJoFTcZVtQXhPyMoyDiwPxokNxX8UgoeQvIbB/4jftV8kx2hlPGO5pJYRWXO7lj6mgjdT3YW9kY5LdGKDYb2pEkgwaEtm3MwnTxV2g1Hbs1k2Gp111OMxvg3NebhG0x71qlO16yJ8NYSCfl1Zp1+FrUj+FcL5F/T1BIZ+YniV4bnRYeHIO2XR1N2F9Mc0fW/E+z0+c0DaQa5pLE6zkidAzJAyPTzQXoNRbJ53Fug32GI6QBILx1XEwh/6r6CST9VCs9qgWshXLi6THk+w2U6O9nENguJ3mvM2O6aDcqEnazhPa53JPICjcW1kdd6EXwPI39JpFv5o+DQiKWMzvS+IsFG90JQLxDRI7vPSWDniJcfPNg4waf1i+CAWXLLDiZa8p+1gsL12RH41FIHkKkGlAKT8pE9ExJDvtFCodXzinMvzQ7OkeYFPrpKuQnPmyJsu803iA/69wELtjbNG5P/kCWMMOGo2mQzdxTkV5BT2+QA2dP1oPjquFYZ6/DLhBv0kyT2IWGmxIm3mOFGh1gFd8a/C1GANWHBgQEt55epyHOObnGFe+gbYPqXAmlM4J1gLZebvPb3URMz77G1v0HBdK86Ief6LTHmxh
 tUAxnJvk
 OAjcUUHARa9doPK0j1Wthu7+0nO9Gjjc5KVajJYPZYv6uLOC3iHidgoytFbTdPyvsPx9t7BKQifjPQ9Ev3E/xYCTsVqUCqWm73/xrxj5NFFmXaHvTSyWvaOMrVHVdlB2FJ0Mc2s6B/I4dc/Pd5jQZ6mqaHFyxEZ4XWo7LSB8G727HlZ7fjGwQF33rVCgnDm54z65fyxmte7TCqJYqF8caBxf1F8AGCbPYgvS3OsO/mE0RoNuHmEKHR1vjQcjUWn7zJZMD9UfMwoF+IJ7kQqJldUGlGnweZyEM9zo72FwqcmoTcb/5WqmP3F4AnXBNIcJZq4LdNBu2S0KFe+o1Juzwjgq5o7YvFd8uN6MqaSz3m0brST5Rc9Yzy3rDNJSOk24IDGAW25U3MYmS5LSDWakUWNf6uVRw8WEQeL7t8oIYnwdy4iJvM0YDdB8XeT4pATR4PfDF4GrIzivVIfF9AszsJdg4Z6/8ICuBPPb2pBejK5dk5Ea3pVLKQvALgOLtL3LEHWkUGH1g31dImuFqmR3morRCTgPsN9czlENfTQ3ju+N6WF+p08u4LXPA/qZXE9qCZmfFzalfnZWSfkdpcFnozeTMhkGvUnotCMFBrKUzDPNkxXbdEtf0J3sSh1elxVibv6lxWM9QQwTq/j4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
> 
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
> 
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
> 
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
> 
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
> 
>   kernel BUG at mm/migrate.c:377!
> 
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
> 
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and fix validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

