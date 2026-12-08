Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90A26606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKec7Bg9
Received: by kanga.kvack.org (Postfix)
	id BA9E86B05B3; Tue,  8 Dec 2026 07:27:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B33DB6B05B4; Tue,  8 Dec 2026 07:27:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A216A6B05B5; Tue,  8 Dec 2026 07:27:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 77F916B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:27:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 01F60120C2B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:27:56 +0000 (UTC)
X-FDA: 85520742594.13.E3B48A6
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf14.hostedemail.com (Postfix) with ESMTP id 37AED100012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:27:55 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RKec7Bg9;
	spf=pass (imf14.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732875;
	b=49UZi1i1yZbzyeu3NCllGBjivbBgjrU2FtkaOlb+w5G2PVwV+yypDoUJTYBo4lWC3s9Yto
	GftDOFtsRyRvyHO21Z3Fb+MR6mk6wfynx7DISbw69UJwKu5HTWdiBD2XLHQCC+GpI3xSul
	HjBATLqKO2QPrM7ZJCdOjUGY9koqeRQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
	b=x9Bidh1N5TrwJtNpMU8I1SXfNSg/6EcZDj8K41tDENzX/jaQJOvIaxLU+J/PJk7Ul7CRrm
	B9HMymxuwWpKiN5J1Vnz9RbSDJX6kxUIsoo+y5NKtcdpPmUynJqEaSzfHKsH3x6gKvakBj
	A0MdUK3ygTZrNGLtu9Qtqf+foGlI7cU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RKec7Bg9;
	spf=pass (imf14.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso8006718eec.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 04:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732874; x=1797337674; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=RKec7Bg9KxjS8ZxQQsLTRE+qJfygPEhCjFuNZoE4vd4z/1xJiulGh3HiEncnj1sV7a
         peTGOWUCUwyQVUEF4CO3FKsbRqS5NFOhHCSz4C7cz1Z6abZVLCp4njYUPPUxRjqV63Jo
         cFI50fAuAHN4myyWChHtMaL/LhqMaP25mN2x7jo8RWSqKTY8emBKZUIG1ygvoOTIo4y9
         gd3pq46hnAR7Si9jfZPOZ7gqQVO1D6TFn7kNS35i9HQKIGB6nhj5/Gt9kDU/BhZq+b4Z
         2Qc7R82+BHWgUSn3k56SYixJOYl5x1Cujzyqv31kPAgDOhsqCeh0vEfY1Nc63Lxm/udH
         CHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732874; x=1797337674;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=UF4uTj6otdH4N9iS87F8XYhqxpQQfoy6dXBD0Xp03RQDQpe1Hqld0t9FNHbnX54Syg
         rbDCt6f4h8zGlXH05m3Bv4tZSixESZr1m69f8UnKgnL3f8qqfQ6UzpcrLiIXQIlx/AU2
         3oKNrUVySSG0IVidDROV9Csg6Ys59Sz7JZDocjENODvYbxy/5k21v1/Vwbq7G1nWG0Pc
         FCRh+PYf1OK7FNuJcyG93uEs4G46EgwLfXRKs2BUf6/1nFbWvMKAyTBkNEPHeXy+Mdkk
         +9zgi/ukiNLa734dPUwwvPF6O0QXzUNF9zG+QWke8jcUBB3g3ZOmlE3asFmhKekXIWdI
         HI6A==
X-Forwarded-Encrypted: i=1; AL+hErHntXqh9gCFw4qPlkoKYDIfn3WXZhCr4ab5h7yCPvfwUiyKvIcVcuUwxemNmQNQSHV/y4t5Uug2lg==@kvack.org
X-Gm-Message-State: APuU4Z+dkTGXFWDBdFjZTiMWOM+e3/o7WgYcguznMFDh2f28gUdZwxmh
	U99PeSWV3x7CFKQMrZSzP13A2yUrKCodknw43ZCGFVnaN7TTGaxEGPSL
X-Gm-Gg: AZFdTZf3kGx1DccuFhuJ7AC0eHkw1QV9UGpVWWe2tsiyi0wJxb34kp5+h8FqjOvtFfO
	Mk73aShnZCoh1is7UgriFL50ieyHHBZayLlYXo5UIrRBRYbV2kA3NX7StE5T2eg/Ko/skCxAy0U
	HMeMbeDdf9x/cOExX1uP5HOGNsRUh0ztPQZqq62B9V/bB9Q/xjl+ec4lc/J+UwfLj1yxGXnW/NW
	H9S/fgydZ47jf6wTpETLVjfieIGQ8qGQ2tVAlytTyaMWjn5t6625Wbc+CuF9eVGiNvIeOEII2in
	96tbGbPW8z1NpnyQm9mSLoh7rWLiuglBx+U6mHkFLD0wMz6h4M0fC2ZIDVmyEB6v0JeZLsaXsU/
	LYG+CLpkqEpC3I7d8vXqPHHawnXe7reOIrnbFGb55LGZFR8gSW/E1Gof3LTvN9BU5NBHHS7Xtgm
	TIE/3ZvdNUzK37l8FyHL4/Ipt3QHJLXcmNc88mqxVBjYTs07r6Yz2fhYMiiNoUfyXSk8FAeNSWT
	KAUv7rOUFWUirmP2mG/i/VywkjuNwovwUo16qGmQlDNb/Ui94Zd3sHozX9iNOPdLtZR+yGapcQW
	bcfxTfW0fM1hFFh+3p5RoETsdPU=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1b5d705ecedmr13107550c88.5.1796732873612;
        Tue, 08 Dec 2026 04:27:53 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm9222734c88.5.2026.12.08.04.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:27:52 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <axfylkW0wUOBPu0C@gremlin>
Date: Tue, 08 Dec 2026 17:51:18 +0530
Message-ID: <jylkufnl.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin> <ld60uv4f.ritesh.list@gmail.com> <axfylkW0wUOBPu0C@gremlin>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 37AED100012
X-Rspam-User:
X-Stat-Signature: dudtxrbda4i3k77q363sqzdpxxkmtq88
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796732875-293201
X-HE-Meta: U2FsdGVkX1//DqJvxIizfweHYualMrXEx9J69x7IzkFM4ytpqFhVn2whECR3l+PyDAETX/ZBdw4X1HFOwQrum1lzVN0qXxaj1RrQWYaB7KNXWfh0orj+HAfllnoFuuikuD8vj70ACtJvnhsgGM8fKfQiU9kB9tJpdBdGYYuxILHOfNniyS6JK05GjJiEy0uwCdxehmu2fvuT6HIMbw2ktjNa0Hn762VZOR/G2ELgRIhwjrLjbOlq4W1ypuJiPNb+re0IemcmwzeTR5BtfissvXbJMpu8A3qh/VLMLIjmxwZGFnuRVgAs8hX74AJjlg1plFxWkI/mQ06UMjBwCrWzOqkmqQnsSH/qsbYxYRLMHCzNTgKr7gaR2P+YxpWlLtDl/ydXn1BqUNh0VOnrNfSokuAKCmSyXxXk5NSMQPZISfOR27eBufdPjlNsTiVvkkd1M2GUow890nfVDa2nUOj+VQ0mzfz5qrSfhsueFcisWpXFOreUdjf8vepPLeYA4RR1kuHs/zeNyK7Oamh0jzjqcx2oOvBma9v8t8hS9wM9js9Q+FRD6X2NsglaeGVD75ycdIxUnNfbAWpJs+lS8It9fdcdSZhapHWwBnVTBquaAPYhhC52/M4C0mPs7zH0d9zzXr26n+msnH4BWP49HI0+wEwJvcVFggUviwB39KWrFr6WhtUoy3VvAoayf/VNSJRe422chw52XdVwdp+WgxhW+aFy2rMAwptXAvSmNTjueypm7MI1mbAM3AQp85jJg5zMMfnZn5hmJhGL4yytKvnngNEbAuSYbAyRR0o7yTphf0i1XDG7n5VmCEuXlIldQWK8KJnUGe4CtG5dVwKYYtEkKHpvf4tkd/fNAhO77k7k845RQtx8VYeT1r312zZZhzWtu6mvyHu+lHSSCG8KWF0L4bK7FAdv1QZnAuCfCeFn6F7AAOSCfjOlm+jb1aweZCjXQycKS+JqKGyvzGkomyD
 C0THnprH
 tpmeiStXcbig4jtmLvy2ecGDAvxbfEVUZvoDG6dWXUdpLZ7h04LFdESGMyDheSJUBJHbgZ2QzagdlRuWh2CwDiq4FZArRHT8pBMzsdtnV2C5GjZuCoJz4Xvkp5ap3XCBdqs58GQmADsDedLXuaZ9F815qYZLOqHsBtrKpPYWMpFb0IS4ZMiBd3JIInqYpLpcQg6Jz1OAcp2O9l7rh/hfL3fMGgipty0eLJdrXEGnw0yk64L3USqgmv7HdHu/NNGVwvHc9Hx3CyuR1bWLqIcktNcdYpfPAyKnaEyuffl4e7Wuu7fOEnDqLt4+5U6+X5F4yX2IQAQLZpyM2wZt90Q/FuZD3xE/xWewEsl3nTmklmPBKNZIC5CCJOz0PkRRKPXDHTmPKXYgKwTL6hFvP8JNTubZOZxt5ChHi0537JloEp1vsEgPSRoYpMjDaLdZRW5UHduwYvEIZNktms+xjjaU5p+Q0nm1qzlmayRHE22PdU83EpsI5vAtxRhz/Q6IV4tTK/JIWhZ6Ka25f+pFcGffdnAS6SGQwJlIcmvKqZRWLATJJCbie85P7t3qZWIz09bSiF6digdfv0S5Fjs0SC6wMsXlMdncNSFx6SNzJJRh5Z/G2aoTzww39ry0PiOsmzb95f4xO+5A722D05os+9gMH0EYp4F3mXPaXvj8+4SWEqKkbzL5wUrP7PL5LME+GW2+gOVdqbsYK4VvFai8zxi/7d3JcxxiYmZH+q6LNsogU3RI8lFA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>>
>> Hi Lorenzo,
>>
>> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>>
>> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> >> Pages of a secure guest are moved to device private memory with
>> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> >> memslot is getting deleted.
>> >>
>> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
>> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>> >>
>> >> Also, it seems there are other existing issues in current code.
>> >> For e.g. The current code can turn KSM on for the memory the VMM never
>> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> >> it's memory.
>> >>
>> >> Note: This was spotted and reported in one of the series which was
>> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> >> powerpc has to call into an mm internal functions. Besides, this is the
>> >> only remaining user of ksm_madvise(), outside of mm.
>> >>
>> >> Let's fix the existing issues and also address the reported concern.
>> >>
>> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>> >
>> > Thanks, PPC guys should take a look
>>
>> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
>> But yes, will get an Ack from Maddy on this.
>
> Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.
>

No worries at all.

> I meant moreso the PPC maintainers in case there was any objection there.
>
>>
>> I was thinking that these two patches should go via PPC tree, however, I
>> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
>> upstream yet, which can cause a merge conflict with this patch.
>
> You mean the fix? The conversion itself as a whole is ongoing long-term work
> which will take some time :))
>
> Is this change predicated on the fix?
>

I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
Since both are making changes in the same file to the same function.

Since your patch will go via MM tree and this via PPC tree, so I thought
maybe I can wait for your patch to land in Linus's tree first.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111



>>
>> I can wait till -rc1 release and then rebase this to be queued in
>> for -rc2.
>>
>>
>> > but I love us un-exporting ksm_madvise() lovely :) So:
>> >
>> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>> >
>>
>> Thanks for the review!
>>
>> Sorry about the delay in responding - was on travel last week due to
>> other work priorities. Cleaning up the backlog of patch reviews this
>> week.
>
> No worries! We're all snowed under ATM I think.
>
>>
>> -ritesh
>>
>>
>> >> ---
>> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>> >>  mm/ksm.c                                    |  1 -
>> >>  4 files changed, 40 insertions(+), 57 deletions(-)
>> >>
>
> --
> Cheers, Lorenzo

