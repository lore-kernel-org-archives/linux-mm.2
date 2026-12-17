Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41898606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iRFEZ5VH
Received: by kanga.kvack.org (Postfix)
	id C463E6B05C6; Thu, 17 Dec 2026 02:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF7536B05C7; Thu, 17 Dec 2026 02:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A71746B05C8; Thu, 17 Dec 2026 02:39:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 80F4F6B05C6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0D689140229
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:32 +0000 (UTC)
X-FDA: 85552674984.11.9ABA1EB
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1E00D1C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:29 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=iRFEZ5VH;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493170;
	b=ADS69LF1PJWdl/R72gugPqOgRI30Ha64CZsvcg87Fc705BI3bPgZ4j1XnoEZ8Ltm6LGllu
	j44S1/8Nnb0i8Sq9vhMwmjstXShcbHf9RrmKtZsZmC3xXqDbQxLxO83vbaq15NiMi4DHUG
	NJJhez52/hx2DZaR7cx21gHIFAFAqd8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
	b=SI7Ku2Gm0aT4x/vZdDyfk2AG8rb2vh10ML8y/p96cYIJnlCTDlghRQrGPvPcS0XuMyO03j
	pVe47WmNN1QktJ4ucol5gLTFwGR8R7QsbexjH1kI1eRY1otBEVYf8vxRL/rz4stmEndNKr
	837v3vSBn1oe1jWuQBFyG/xhOl3k2tw=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=iRFEZ5VH;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365d26ccbdso6281131cf.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493169; x=1798097969; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=iRFEZ5VHwdDaas1iBZ7ARwCFygQD6MG12fcu2f5ZKqkhaMgkvW+F0o/pe4GQxNZjll
         4gywYEyrBhLF7KITvoG4e+M4E46YJ8nXIi3+pla0kI9T8Dz4WC4K57wwpHyY7ZiRnBxK
         KyPNfpIFddSMU03e4WJvOysHHxz7DuEmJLFR/2h3Ds85rUvQzSPF3Npoz3cODsDMKXh2
         JuPwvC9ZvViszkQpPNd33fbJ5Kay9jLH7kELnihHpFt6iqy9i8OopHwZhGj/12AAz2cD
         zybayZBZCuAk0i9fAZar1O8c9JfHzXTN50ZH8ZTSm3exkvn2S+GqMnJvbhgy0WGsf7uy
         xRWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493169; x=1798097969;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=AzJW7kFgbIBPJT+b8QBFboIirIrD21cFY6n3D2ynI08elfYUngtvNst+itMcR6dAoC
         izepYvxLVdCSOya4zF7vHPLjw3vteBnQN7jSnOKkhp01pufB8qp2lLgUmGgFrgXJGL0u
         eGJl2bfFAhDE0wbguVVw+fPJHmRf2UWzrzVWFjSD3q80f4W4PnfxoICbN7nqw6bjFN3n
         OYGzDWQ3CMBKs0/N1EQdahnj8xIz4IObq8QPLFzrcxPBX2jrU0y6X9ZKyp7561trwIiB
         gzQ9MLDvfs7tlyhJVmeaJ9VOaOtTX0a7i2XpDFOAu5dAdi7T95NM+u5I6mUjfSSoQjDI
         93Lg==
X-Forwarded-Encrypted: i=1; AL+hErEOV1rU8ylUPMhXUDeoQXVQIypVcSdUelRh8JJuchhNq4w/JOS1J6X4YWFbRcge8LBvr2kisVdK9w==@kvack.org
X-Gm-Message-State: AB4q+uE4BgKaBOP1fiVSd5ryGEO3LMg+v7hO5xJovZFYfSOVoNjxjQOj
	KQFo6Gj9v5eJyg5F2zm25bJ3ZBV2n40r6PpLRulj+6p5RPz54zS13OJQFmO31Z9Qz9k=
X-Gm-Gg: AZFdTZcV8Tmayc7yAjYAb82k7pa6R7MjzETIFOVEJPegi5xyvtxB+qPeKb35CFLEsTA
	0qNzLSYZzeP9uzRxkSvr8rDCVBtIOifnkZhNPAlleh9y9geUY7zfMo7L3VD1wK1ApZ1e6pxfV/O
	mwQLpJcLHsvTsaq/Hi/oO7gMtg/SE5FdcUR0/3lJL5JdZF7BC3IaYhqmvcc3CicL/kQCMfYaLSP
	rz+f9iDBbKMA8i606RsmSbn5HeHqUOhISd5wWzXMBHXAzRQ/lYl7qQLP5MDRLzW2LQmiQWqUDAf
	IiXxCE98/ICjzv32+afIUhkLycfGg/2IeMDokAj2lSwFLFw7ArjfbMS952CdRXhkuQRvCNzN6ya
	uPVxNViugonSHUKR3z0XQ1LylzZzitVKCRm6kHcUSJiTnQC1AhksfJAr04w+YuexfNwnyrd9wBc
	22TjcFI4GYLee7IRT9k6eKPkk10y8yS/dOkU/W6Kehy/mNRmd9/+3uV17Xg1hbTFCee3Vgzn2aQ
	fLv6vECRfiAxvFJrX65W5qKaNcH+SmJAmnEfh4b9Ouk4rbFO/WPotNekfDThwvU+PQBV0Zd9P0o
	jM+uSiNjkuxrZnjzqY54cT9shlKHjmaCpOHqsrpcNFKoH/3mi91LknXCqAJJnv8dir2UQLZ03zM
	F83zy3g/gOsTpo9Dg7t7UcagBWLQ=
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr150974785a.75.1797493169069;
        Wed, 16 Dec 2026 23:39:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581b1bdsm38132986d6.25.2026.12.16.23.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:39:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled
 by a racing write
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
In-Reply-To: <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:39:27 -0500
Message-Id: <179749316743.2329398.6992676448439197861.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1E00D1C0004
X-Rspam-User:
X-Stat-Signature: sut1zdqw3zydt5uigpa1oxd8x5ctex95
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797493169-415042
X-HE-Meta: U2FsdGVkX1+Z8eDlfnbl4IZXRp0GsB+cwTGSmKQVcK8TTvHtS7dzYuXqAf7+l4EF2Se+PstL5S78RzkA3xLmyEaqU8DdRKmTxdykHOutdLxxFNxwDZLyytq+VGf4wgJ5I/uJtqYOZyvcVf+FwPNAyJjQVed1wztYnySFU0p54nNFB5HLe693kSCHRkCe2gG0oIqI0zuZD3gd2a+xbVTmT0P+RnMOV8pVJ+lpDzA9tkFrxmiGP5CsoEpQVJ+rNWsy7LrnAfymhTLkr2LyZKjDVN98gfOHHMeg6dR1ZV5ITDTCITsngTrCSEy2O3svPHwLQIZnuX0ftVuoHy3dwutOtbs6uUf5tfK5Gha8OgRfS5ia2eQJR06kyFDNd2yCuD9OhSFfGA+EyRWEnoys5dxept7M/M50Po9rfTlvYh2njHWK2abUBiDsbJm9GMcQAy/bYGx/5OnJi6V0u6/U8rudeKemLStcbmSnNs1DIT1qcx6W3YxUPT1C+h9wTPAGoDtrsjyx7Apv2O43Jb6VUc+9KP9dD/NIhBVUtk5+lQJ0lCxr0LWDNyWPvneUTLtONItAnaEj1iKet2HHBaR7C0qAoiQ6ITfpjr7qE8RNztMBFaXFh2m8Gg4eksQyZhAkk/0iFjydbfkYp31uzYy46JY4gmWl1ob1lveYgmW5pb0lEHU5VsRcL0hVaajKi9kf9c5LEbj0FrnjrqC4/jTJDreV8sW7+HIMgmtGxzbAHSZhXDbT299TPdIFmI8fswc3urc6EGFSMMpuX/czkHLjP2Ax1rx0lJ5W3NL6Z9/9r9UQM9Zdpjc2SSIhHxKU0vaJl+T1Q0cGgZSLtVKb0quORyswyg13l32ku9QVbbF2MBXCBbDrPypJ5Zje7wwvlAf6Kfk61xknF/PAUMKVs+gTHQJgoEf+ZGxawfznPga0dbjnUzbzI5WI3YQ1V3Zmila6GhjVcFI2x+NsRpQCyJxDHEP
 /Klj4Luo
 eX5f3ZU/bS4I/SN4zY1Ra9oc39MWp0sngkZ+7e1p4IPqfnl3Q0/tw1qCwOXX0cVd3FRjAqYndU9Gxl6JX6zWINKxhoMaDmk0qH1uFRDZBrBOR10P3iAkb+p+BhELZgpShfw2q4d0T414xyGj0rtxop4st9DM1/MGu9BBcFMC6pwsk5gfz/F2SfIWEyVMVEO900nJn4eHcMshyfLP+xwDomZlZj0aFB00pdN2DXifhbBqmTlXm51PDA2Y388Kzj5E9PsH9ulXKhJiL4UpGldUF6m0wKwtDFsiAMXvv1u+YYi2foyaYZUHQFsjsVFW3pufIR+VUdxKqWRV5FhsfykSRs19jNp9Wti/RT0bUY2geILgq+VpRHTK1Ar498Vx07IyoZsRyWLWAfLdJmrvyxCUV7upuF7X3ns+f/XCwzeExV1gzlesxjhXyGtcRhT4YkS8nkZQl5ov3YolWZhrJP0BxFEyCsIo2kSQUgVsEGESmTUftgLUkK66H4oimFIiNI/syaviyt+W/MHm+v36uyqPDunJTl4MWOi3xuZBowIMVt2gX8yD2o7ctSotNx0dT1sUWbzR615WBKgMOjW/Pb4h0rFCeyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_splice_read() finds a hole, it splices the zero page up
> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we splice zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: bd194b187115 ("shmem: Implement splice-read")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was really confused reading:

shmem_reread_isize(...) {
   if (folio)
       return i_size_read(inode);
...
}

I was thinking there had to be another race condition here where the
folios get replaced in the middle of an operation.

Found a truly contrived scenario:

   Reader                   truncater
   get_folio(folio_A)
   folio_unlock(folio_A)
                            ftruncate(...) # detach folio_A
			    pwrite(...)    # attach folio_B
   i_size_read(inode)

if folio_A has i_size=1 and folio_B has i_size = 4096, then
we'll read beyond folio_A's i_size and get 0's, when folio_B
would have had data.

The race condition is so stupidly narrow it can only happen
inside VMs - but i did reproducie it w/ a kprobe to simulate
a vmexit.


I think you can get rid of shmem_reread_isize() and just do the i_size
read just before you drop the folio lock and put the min() case in an
else block.

have to do it in both shmem_file_read_iter and shmem_file_splice_read
annoyingly, i don't see a clean way to generalize.  So this probably
replaces both commit 19 and 20.

-- 
Gregory Price (Meta) <gourry@gourry.net>

