Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BBA1606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tr7L3gJq
Received: by kanga.kvack.org (Postfix)
	id 4E6826B00EF; Fri, 11 Dec 2026 20:10:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 497006B05B1; Fri, 11 Dec 2026 20:10:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 386496B05B2; Fri, 11 Dec 2026 20:10:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0C7ED6B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:10:09 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7C897140BA3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:10:08 +0000 (UTC)
X-FDA: 85533549696.12.726C4C6
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	by imf16.hostedemail.com (Postfix) with ESMTP id DEEA2180003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:10:02 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Tr7L3gJq;
	spf=pass (imf16.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.50 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037806;
	b=iwPq1ezJlgGGV0Izjt5ifzs26jhyExC323n96llIG3C6YWI+3qodipxIX4gaMMboEqUfcT
	3r2mQAFZIILwZ7ZiqjOMf585xwsFL9J08VosI3AAWGnE7aC3THGtLT/HDG6okFYfEl8ah6
	HUU+TnCt8vzE0w0Q+Q3gkCvRAryDDvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7dxHhQt3cZty2tC3d7MQJFfgYuuErAJDDHkQ3f5lQFM=;
	b=qy3Gsf1OglmU7Xu0hWYOy7Yml1AT/L6EpmYUZiGuIQbiAOT8eiXwr6BTIywu5snPH3Fx3z
	OuEFyeZ/aEbfE4cHFe3TDHmaXU4hm7ekVFM15EyWnKI549b/rgj1JiDhpUV/B8yWKyLARb
	SC1N9/+S27kEm90HHkPH3ux3VYpkAs8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Tr7L3gJq;
	spf=pass (imf16.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.50 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wvb59d2vzi9NU0+PqBkz3K3JOhULdqikK6iAmYEMI+0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797037801; v=1; x=1797642601;
 b=Tr7L3gJqr39Zt45Rmk60TlV8/nk45GpN9SvW9txdbyc5vI9DTX/iMCNU0TpvpVTiAccYL5Q7
 RLCzb/poaNAiXclVj1vDcaFY2GecsGv+ybugl0bgE6N2+DJnNQ2oOmKBabxRKnj3WqeMIRA9Hr7
 dzcAj8TcY3l7kkwtLnme2W/Y=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 56b0b0435a434f12;
	Sat, 12 Dec 2026 01:10:00 +0000
X-Mizu-Trace-ID: 56b0b0435a434f12
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211193500.17564Bed-hca@linux.ibm.com>
Date: Sat, 12 Dec 2026 09:09:40 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>,
 "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DEEA2180003
X-Rspam-User:
X-Stat-Signature: t6de4sjegfs9pq3qmbhafmnjpzb4rwd1
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797037802-391117
X-HE-Meta: U2FsdGVkX19Gp0i6A58Bb+5RrZjcOvdBMV+p62w9z2uiyKkuUAJ1LKzReuvpIN+K/Zy1NH8RaeRyZ+jEhurqktGdIsaai3abzlxVgDcDQDo+n6Og0yKh55/f1D6X6anCV9zPZnM9wdDJirZ5Sezzr/LBl4hxt66sV44sbH9hAOqQkb8nnWJg0rJmzq2mDHAY5nEeyuT+vHj7etBOi0U9KYzNml+iUe2U/4Qpr10fpKic/bqvTKcFT3SKFXNm8fv1ETBxk6Co/Q46O9rd+ecVHwVkymBNhXQiUEHNWeVie0U6uzoZgO8tb3u0qcuN+fSGQrvGNOqXZnayuOmGDOuzUl449qLmU0SbWd9rD5N0fZ8JIMD00voupg73F4H90Nl0zDBvs/Bv4uGNt6z0x29ILEWPB+CGE2jqgtGVu/AoIE6Pq1fvyb5/7LwXmGaLFVA+8jwM4YaaPoctjibwA3EwqN7xC85JcVFDYLGI8huCPPlz7G9S7LjeZeZgy5foJofe7Rwdgw/fNOltEl6GdANBh8NbCbZUZRBjs2TlyOKZTgqiCVyvRu5ydLHLe+2/Joxzt/GcOESj4CYLDUG1y3fxpg6w3D/v4DInlXT0OlSSVW0FUqlVNGwtEHM1cBmv+P9pjy1XMavaGwL+sua6aApYFj2vSWt8VfVgJRm8khO56cpnKGx3Ijrfsc9X30VBNOpBp2Qf4Vd3Y1jJQcUUtfeq909t4kCEqk1wMVVcnd6VEDuDeKY8/MVVzOogEf3HnY/DGv+AosMwFkyOo3i3yh1G3RLkACZ5ziATWf8gLpxNlBzaEYnUAA1Y/EjON914L1PmRHg0dGeiIOrwuI1xSnjs5nP7dHsJkgrFu11gdrHJU/bzpR6hmPhdm2XdtOVujBayJzKdQll/Dzl93IsOLWGxdYIW0kqWQNcqRJom062s2g+j0AVpCOOyKpxQRXJMIeoUuHkm18/VhG5MxCKVL4x
 ZLlTZlD/
 qazBixRTj6NfdbKJaLDt3n5FSBki1zaNR0k0TfmZVbySu6QzQjjEXByrOK86F9Ga6v7HA6ffxj2tgPhiBHkq90mZBQr8pEh0UuSLxjcUFKi9SUQSHV6Ausf4jrLIFCJRGHCvLg5CO4HhOc/2UHySAJ96OZ0dbBUd3sLqO8YtnHSIUMiL3FSqNFE9uLHBEvGCYTqqqOAhrYcTBkSWhu9WJcKOmNM6UBxDXVMGdVfj2hpVDszAek6Wc/BL3puQstJLuoZI/6idehUS8m5TEaHqH4HgEOgWcPxNmo6kjpoKMlinGIOqt6fUuIYk3nVCQswq91HLFfgwHqfqqw0lJj+26eZZNbZ1uk8UlM6TkQO7NuG75hQpJzbXB4KtcQyCLzP1lg8OYezYe5q1AQ6xrFV2nwGflRa/rMCDwN3fJNZjz3HVAfLFJjTImnBpmNj4c80CnmD/0PrbqEsbatBAepAsTd5YRy4Z6CMPs7kx3TCzZ0wYC/LyJOuIrj60fcX0piPApGYfHCm8efMyRmGeQ6p2hTro4X+iiVfFGM8vSnhhUoWtO2A4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 12, 2026, at 03:35, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
>>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, =
using
>>>> mm selftests. Everything seems to work as expected.
>>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k =
vmemmap
>>>> mappings.
>>>=20
>>> I performed similar tests:
>>>=20
>>> - 1M run-time all mm selftests (HVO enabled & disabled)
>>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for =
this
>>=20
>> Thanks for your testing.
>>=20
>>>=20
>>> All passed now, with the exception that I'm getting this new WARNING
>>> even when HVO is disabled. It doesn't happen on mm-new w/o this =
series.
>>=20
>> The warning comes from patch 4 ("s390/vmemmap: Use the generic =
vmemmap
>> population").
>=20
> ...
>=20
>> It is unrelated to HVO, which is why it also shows up with HVO
>> disabled.
>>=20
>> Minimal fix is to restore the check in vmemmap_populate():
>>=20
>> int __meminit vmemmap_populate(unsigned long start, unsigned long =
end, int node,
>>                               struct vmem_altmap *altmap)
>> {
>> +       /* The vmemmap area ends below the absolute lowcore. */
>> +       if (WARN_ON_ONCE(end > __abs_lowcore))
>> +               return -EINVAL;
>> +
>>=20
>> This keeps populate and free in sync and restores the previous
>> behavior (the out-of-range chunk is rejected at memremap time).
>>=20
>> Please note that this will still trigger a warning, now at memremap
>> time instead of memunmap time.
>=20
> I believe this needs to be revisited when I'm back from vacation -
> initially I though this would be just a trivial patch set, but.. :)

Never mind, it's already a pre-existing issue.

The diff below makes request_free_mem_region() and mhp_range_allowed()
avoid or reject ranges above ident_map_size, so vmemmap_populate() and
vmemmap_free() never see an out-of-range range.  It matches other
architectures: riscv defines it as the vmemmap-covered range ("Needed
to limit get_free_mem_region()"), and arm64/loongarch/x86 define it to
their actual direct map limit.

I haven't tested it, but I think this should fix the issue. I don't have
an S390 machine to test on.

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 56da819a79e6..b497d06351b1 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
 #endif
 #define ident_map_size         vm_layout.identity_size

+/*
+ * The identity mapping and the vmemmap only cover ident_map_size.  =
This is
+ * the maximum physical address for which the kernel can create struct =
pages.
+ */
+#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
+
 static inline unsigned long kaslr_offset(void)
 {
        return __kaslr_offset;

>=20
> Thanks a lot to both of you for helping.
> This is highly appreciated!


