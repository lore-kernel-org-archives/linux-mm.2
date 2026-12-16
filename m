Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C547606A69F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffpA/tAS
Received: by kanga.kvack.org (Postfix)
	id 5C0216B066C; Wed, 16 Dec 2026 15:43:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5981E6B066D; Wed, 16 Dec 2026 15:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 486FA6B066E; Wed, 16 Dec 2026 15:43:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 16CAA6B066C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:43:33 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4F77EC0B5E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:32 +0000 (UTC)
X-FDA: 85551021864.12.1608E4A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 773C51A0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ffpA/tAS";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797453810;
	b=wmcEGPB0zstqu7RqnFxmURoXbIJDHuXEroG5LS1hYamlooNyrmfC7TYUkZmb6z2cJo6bjZ
	VEmB6gHYnVBjF6z1RBBGkVamQhABuxmYITBv5l6C3xRD4f3dGCV5QianfTSPu+lSdXRqDK
	eBlQuswRVP6hvfMYi4VYgGzlGBPHEOM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797453810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vq0+xqYkWK+Ejgy25ql54iCJQT36+VE1M35rz6JJiOg=;
	b=pmTmx0iwQgoR5S20236rMHWqvl41FxlN9RFCQFpo7/cdg2CO5bGeI13zVMQ2uHcDrrj2dL
	h+jCwKnG3sN4zB2zXtvXEEtY52rmfO1vOVkx1z8IEYmQ+Jv21Zao81Cepe6QQO7pGH494N
	Cc9m7ntw5FJBabBSAQhC/6DVpPR9Vfw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ffpA/tAS";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3EDB4111E;
	Wed, 16 Dec 2026 20:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435C11F00936;
	Wed, 16 Dec 2026 20:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453809;
	bh=vq0+xqYkWK+Ejgy25ql54iCJQT36+VE1M35rz6JJiOg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ffpA/tASO5PNPvcNFx6HiwKM24ZqnTZWkLoI3fu+WhDOJdXIC/Vv7kpiIkn27/L5b
	 4jQtAA86Yzn4QxxtB3aTPw8EoK5DSFgoFJO8Mzy1kgLGuooX0mzrZqgNK68p8bC6hd
	 FTHOTZBlyB8vwfYZtR1OU9bTHfrWt/r/e4qSrj8sfzrNOXpQmcB5Ii7XLiYiFY7MyA
	 V6zyF52/mRG0wG8P1ts8C79moscRqlGWWGTJyIjBpBb3zCq8b3+RYsX4Ejt/wKw2Xu
	 p6K7UhSi8XBXpzArfOv5La2CIWtAvx4ANy0mhkIS9UTXjHOYatLViAUSNSfKdfRHD0
	 KyUYAqDrJ3KIw==
Message-ID: <cdfebdbc-00f5-4e67-be5a-392c91c053c7@kernel.org>
Date: Wed, 16 Dec 2026 21:43:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: guard the raw PG_referenced helpers
To: Barry Song <baohua@kernel.org>, Zicheng Wang <wangzicheng@honor.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ji Zhang <zhangji1@honor.com>,
 Tao Wang <tao.wangtao@honor.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Hugh Dickins <hughd@google.com>, linux-mm@kvack.org
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 773C51A0007
X-Stat-Signature: rojuxyf3ysedkbm4ruxh3bqpntgeh7ro
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797453810-196233
X-HE-Meta: U2FsdGVkX1/6TMTctYeTF6UILiRl2rSRPnhT6KVmv1TCydFTDq2XWpe2PlAcgvL//k6jKVctdXw/V0+/aAAjChyI5I5ZSFKhj7zkkJAATWKGk/NHvvnfYKdYKknWNKhn1Ns9w4heUx3kSyd2frqVV7Sm1em8NAVU1cxjVBIDYvO8pusfvnsXqPwfWlTtu31Qep4P+lNXGYklAPRqPvoCRVeaStCo24Pa3XaLNTrDWGnmYz3dto4yRsL5WaV7ied5KUbE6dwd7Hu6T181SypaBfWVfvTvLt0UoKlkxMZYrh0ocJ/RH9DZsS2PIuTtRS6W1NBQpECoyPAMoUnVgauUHvka6XtORne5KiiykUOuEKPnfPG6p7lR59f0jjngYTCOO5g2FXnOkSuDfJ2V1dC+yKDdhhqruw9S5UMJoAQa8SKiQUFRZvHBgOxYxtHhlGiDY+x/rESgiCUzaYB5tI0bAcMsC0qxZdjUCeTYZzahEIxHFj61aLSrUhRBfEQqHchAgYETZXWH71K7u/mvsDIYfw/c6EhPOHFs+fi8kvJPWu4MZN9TC/R2iUlISQY+Ke0JN+U3HEcpBYeZXc+97TOEkQEbpUp93Mff95FPS6/BZTSoZ0YogQWMnEqskMFroI6fu5inPJXCK97xdkxd4ghZgEuTXWlNs1y5dZajuujWMZaT2lEcFwyc8auAks6b8l2kOzMPnxfGyUTnCDAkXHU8Ym1Jonysur522UphuSq/grr4zD1CGRkxNxU5/QdAHXMw5V+QXYlTbA97J/gEGSXVUvPVtFRChmZv12a/Vnnb08aqJlmD/q3GWqaUCYddQLz6hp/bmMVYzZ+u8thkdoYt2wkti9hZleAz02P8IPK/4/0uBGKNTYg/mPpiZya5m1p9/ZFEDEOs0gbuLtQAGTXXAadg+uGG6XCXCUUDlM2eeCOswYjsySWa+EsJxglG1LPZBEx9rItX1/NkLYUGuwa
 FhJ9YcIS
 CZICDneA+fLgUDL9Jd1dDO+5XYmAz17Smlz34Ryzw24goLxLkctg8SrgC4ZFfineE/kwU2X7USJa3UBaMxjjQbcC3XoHEUlH3KR8HQjvYxTepYy2v/o1sUUBmZFoW5y2focE83RYVEJhbyraIdr47hl1vaH5SHAcBM2Te3D01+hbhAjBh0/Dd7pHg2uygUFJrTro3jByYoQFUc8xp3p8sod4n0Gy2QgPDU5Drrwi7AULpiiXKUbvDnxjrrSQcsRXIeh9XZvhKvWbyfDD5Yyfx0TLwNEAEI6UENBkZNfoFseO9B3EOkFHsx8rDSMG58ZRDpXX8nrrfGrhnfnmqJ/0e0GPIPh70N6/cefMwzaBV9CcJvDwHQoU5N/+i+tG6I+nSL3Y3JQ6BEs+UzByxfM4hCdY5AfDfb0dVKr95jUdCRL/LhGS1AgvDzIbGztKV3sFGzBr3zgt4G51jDwjXf9q6/61lWEFRAhgU8SPx0b0le0HKU6+2ue17Tj9Ys6Vu66KOD0aJaa1E27mfOvJRp2tjIEpCP5U+WRH8X+jxrn2dKqVceFln3MOYN9yjQeT4/Jcsc+U2KQ4ggixsQaXPAnjcm4kjl9bIrw6/Yq7Jmtft6vBzm43/Jxx7mhmznCN/UwpJhOnsqFRZ6uH9uuIrKqAgKL09UI9i8/pYIY28
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 21:36, Barry Song wrote:
> On Tue, Dec 15, 2026 at 5:43 PM Zicheng Wang <wangzicheng@honor.com> wrote:
>>
>> Under MGLRU, PG_referenced and PG_workingset are the low two bits of
>> the per-folio LRU refs count, so both bits clear does not mean the
>> folio was not accessed: refs 4 is 0b100.  Treating them as independent
>> flags has already bitten twice [1][2].
>>
>> folio_set_workingset() already warns when called on a folio still on a
>> gen list, where the raw bit is part of the count [3].  Do the same for
>> the PG_referenced helpers: move them from page-flags.h into mm_inline.h
>> and give the four mutators the same guard.  folio_test_referenced()
>> keeps reading bit 0 alone, warning free: it is the classical LRU test,
>> folio_test_lru_refs() is the refs-aware one.
>>
>> shmem_get_folio_gfp() marks a freshly allocated SGP_WRITE folio
>> referenced, but folio_add_lru() may already have put the folio on a gen
>> list by then, so convert it to folio_inc_lru_refs_fast(), which raises
>> refs from 0 to LRU_REFS_REFERENCED without promoting and does not warn.
>>
>> lru_get_gen_flags() is built with CONFIG_LRU_GEN off as well, where it
>> returns -1 unconditionally, so the guard is a no-op there.  The other
>> callers never see a folio on a gen list.
>>
>> [1]
>> https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com
>> [2]
>> https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com
>> [3]
>> https://lore.kernel.org/linux-mm/20261209-mglru-fg-v9-17-9a20fce0c70d@tencent.com
>>
>> The changelog was prepared with AI assistance. Verified with x86_64
>> builds across CONFIG_LRU_GEN/CONFIG_DEBUG_VM and QEMU testing.
>>
>> Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
>>
>> ---
>>  include/linux/mm_inline.h  | 44 ++++++++++++++++++++++++++++++++++++++
>>  include/linux/page-flags.h |  3 ---
>>  mm/shmem.c                 |  3 ++-
>>  3 files changed, 46 insertions(+), 4 deletions(-)
>>
>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>> index 01cc4da50da9..b09b2054458a 100644
>> --- a/include/linux/mm_inline.h
>> +++ b/include/linux/mm_inline.h
>> @@ -261,6 +261,50 @@ static inline unsigned int folio_lru_refs(const struct folio *folio)
>>         return lru_get_refs_flags(READ_ONCE(*const_folio_flags(folio, 0)));
>>  }
>>
>> +/*
>> + * Raw PG_referenced accessors.  Under MGLRU this bit is only bit 0 of the
>> + * folio LRU refs count, so the mutators below warn on a folio still on a
>> + * gen list, like folio_set_workingset() does.  For the classical LRU the
>> + * bit is the whole referenced state.
>> + */
>> +static __always_inline bool folio_test_referenced(const struct folio *folio)
>> +{
>> +       /* Under MGLRU use folio_test_lru_refs(): this misses refs 2, 4 and 6. */
>> +       return test_bit(PG_referenced, const_folio_flags(folio, 0));
>> +}
>> +
>> +static __always_inline void folio_set_referenced(struct folio *folio)
>> +{
>> +       set_bit(PG_referenced, folio_flags(folio, 0));
>> +
>> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
>> +}
>> +
>> +static __always_inline void __folio_set_referenced(struct folio *folio)
>> +{
>> +       __set_bit(PG_referenced, folio_flags(folio, 0));
>> +
>> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
>> +}
>> +
>> +static __always_inline void folio_clear_referenced(struct folio *folio)
>> +{
>> +       clear_bit(PG_referenced, folio_flags(folio, 0));
>> +
>> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
>> +}
>> +
>> +static __always_inline bool folio_test_clear_referenced(struct folio *folio)
>> +{
>> +       bool referenced;
>> +
>> +       referenced = test_and_clear_bit(PG_referenced, folio_flags(folio, 0));
>> +
>> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
>> +
>> +       return referenced;
>> +}
> 
> I'd prefer not to increase the LOC in mm_inline.h any further.
> 
> Assuming the shmem.c change below is handled in a separate patch,
> there will be only one remaining caller of folio_set_referenced()
> in mm/vmscan.c. Could we convert that caller and get rid of
> folio_set_referenced() altogether?
> 
> Many of the remaining helpers could probably be moved to mm/vmscan.h
> as well.
> 
>> +
>>  /*
>>   * Referenced at least twice. Unlike lru_refs_is_active() this is not
>>   * bounds-checked: folio_inc_lru_refs() evaluates refs unclamped.
>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>> index 0da1f1ec2e23..e9ffee7f5e2b 100644
>> --- a/include/linux/page-flags.h
>> +++ b/include/linux/page-flags.h
>> @@ -544,9 +544,6 @@ static inline int TestClearPage##uname(struct page *page) { return 0; }
>>
>>  __PAGEFLAG(Locked, locked, PF_NO_TAIL)
>>  FOLIO_FLAG(waiters, FOLIO_HEAD_PAGE)
>> -FOLIO_FLAG(referenced, FOLIO_HEAD_PAGE)
>> -       FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
>> -       __FOLIO_SET_FLAG(referenced, FOLIO_HEAD_PAGE)
>>  PAGEFLAG(Dirty, dirty, PF_HEAD) TESTSCFLAG(Dirty, dirty, PF_HEAD)
>>         __CLEARPAGEFLAG(Dirty, dirty, PF_HEAD)
>>  PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
>> diff --git a/mm/shmem.c b/mm/shmem.c
>> index eba2a22af9a0..ea824ae5c513 100644
>> --- a/mm/shmem.c
>> +++ b/mm/shmem.c
>> @@ -2826,8 +2826,9 @@ static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
>>  alloced:
>>         alloced = true;
>>
>> +       /* folio_add_lru() may have already put the folio on a gen list */
>>         if (sgp == SGP_WRITE)
>> -               folio_set_referenced(folio);
>> +               folio_inc_lru_refs_fast(folio);
> 
> Could we handle this in a separate patch?

Also, this is stuff that should go through core.git. Please don't indicate it as
"mm/mglru", as that usually results in me "ignoring" it :)

mm: guard the raw PG_referenced helpers

-- 
Cheers,

David

