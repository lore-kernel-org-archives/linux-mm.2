Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E10CC606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vq+KsfIv
Received: by kanga.kvack.org (Postfix)
	id 097E56B076F; Thu, 10 Dec 2026 05:00:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06CA46B0771; Thu, 10 Dec 2026 05:00:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC3DB6B0772; Thu, 10 Dec 2026 05:00:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 835546B076F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:00:53 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0AC011C3EA2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:00:53 +0000 (UTC)
X-FDA: 85527629586.15.E10CAF0
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5393D1C000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:00:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Vq+KsfIv;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf20.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796896850;
	b=dDptmepn2EMO8bCkUc4EdkkmbwQUtJWXL0Uo/OVWPnVaU2cBz8kDeidt4KedbNqqQefVnv
	kq/KSViKnzm7hZeMSvuWaDWxP07eZqe+dq+d7VMFzHNfqewPMXnFtp6ZNkXt3Q1WgAcipg
	nkv6lzKRlfiLZ/2AgNzgwIzHV8Hfd8w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796896850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=ma0/VLVgb8ER48dBGmfXXT0SPamxrZ9sr/ZM3mJTZIi+OskL430izJbvV3cBv5kxKykYZQ
	E4Z4liYRr9R4Y+hcTCCEjq8u7SP6/fdfpjy0JlYCLaRW2OQpHvop2MuxGBlLL2kPKKo2Cu
	Is6Qh1XyGp5vmv6ppMDbFFa0vy82O+8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Vq+KsfIv;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf20.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=Vq+KsfIvujltdyP3JxFOLjBNpp19fpZ1Yij+nSEmmlZxVLYIL9/lof3Jz/N4BgxoZ/13/e
	ymYmkOHaAGnYsWBTY0YR+wF1vMMOzlJoD/YMahT+JdoU3MmxgONz3lhQTYU81wDpfsHgca
	N+1mY8aeGUQPIUCXAmur+fGfGnCFG8s=
X-MC-Rep: binary re single
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-dDGe3mXWMYuGsiDE7D1YqQ-1; Thu, 10 Dec 2026 10:00:47 +0000
X-MC-Unique: dDGe3mXWMYuGsiDE7D1YqQ-1
X-Mimecast-MFC-AGG-ID: dDGe3mXWMYuGsiDE7D1YqQ_1796896847
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so560181a91.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896846; x=1797501646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
        b=Q/La6WukRzjJ9o0lvb8A4qTpgl/+N7YIZm90S0rL70jAkTiQ4eEvfomMhcRGNiLcGK
         l8pobYA7ZYKY5xGrrPOJo4ZVOs7vvqnwSMYfyqIAOvUbRIFzz1yalUFfWq8Fe1QlMqZJ
         T/743o1CMyWVLrR0eBVbDP3jCSVREb2OwfV9TBjRhoIRhNY0x7hY5OYB6ookBLtG0j54
         YT0XitjysIohwE7vI6bAqSRnjE8eAMMQBT6kVNtAvYCGUn4HtJsF8hwZex0RYD3viv+G
         ig1zlOgZ7vYuXg8L4PTNcE8l6MDFPgh2M2DbXYmPOjvW8+nv7yKusDN22jjaE9mNEo4+
         NPuA==
X-Forwarded-Encrypted: i=1; AL+hErECcQBovl0thX1COjOy4DWhGVK45PVkc4K4W2fVtA/2QVlJoRN6Ja4y3WvYvMtFNehcaeWiWxdZyQ==@kvack.org
X-Gm-Message-State: AB4q+uHIlN4SA8/4DPyALUzm0IPuGex33pDa1AO1DJz8DM6GnYPWhCEs
	4jL1xW8nPFsWhxYcm82akrBwGRXvWH5mXtJ0cxK35sXW/2/3ioa2r9OSD4BzwKbwJ7anjVSlFLP
	p/6st0oWM+Blk/6aqOSqe2FyZ5fG/vz2YDcFdD5OAm9yO+oOYm2qa
X-Gm-Gg: AZFdTZcrd8Rd4ZoRUbOkCDji2SgTl1epzFERmH4X/P5sDSoQ3Tv/HOFnJLT7KNxNd/u
	EfT/EbilsDBoisfnFKet+eysmGvhO4HhvIGvyvmE2O3TDSbVFUKxIbS7lT+VdyvlRoGvgzwdDLv
	ZnMPZsWfbx/RP36eUndsY029adCqfcKZucWDcKugEaGb7Keq3wfKv+Gstm14R+/uIOu71oGFQVl
	zsNX9PeRBYY9btMTLJez3YuM+GzKs0fSyS6mZ/uzpB1WwGn21m8RM5yX1S9Hpcm7C7oPx6jgtNH
	HqS0zxqdHT8YPHZ6OjUu5qEiLLFOmWasfyMk37yZLXsOWVG2dBbKeDBjicaBFXGFfrhYdCJmY98
	kGOdAzBbZDUXUlbt/8fnQlDxD8fDrL3Irk3cW66ljpmQxxiJuJNhpgrrszVQmViyVg8cr
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942674a91.31.1796896846481;
        Thu, 10 Dec 2026 02:00:46 -0800 (PST)
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942645a91.31.1796896845955;
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm3527151b3a.48.2026.12.10.02.00.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Message-ID: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Date: Thu, 10 Dec 2026 15:30:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axmSHD658nhKrC8r@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ceyFmZEPYMoj0EDOb8yAnAA9B5dFJrBXvh4Kxe-7es4_1796896847
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5393D1C000D
X-Stat-Signature: z4gtzzhamxyozganfbbxn9hqr5d1bjq8
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796896850-213825
X-HE-Meta: U2FsdGVkX1+78Hao1H0e8LnJpOWrutXyDvrfvGoiB8PeaggGqfExIPswK2hMfhAneejyAtv0++c2VudWG/pLjKGGNzfX34O29YuObErgc6ckiwnHwhPHden2pSEiz0T2OcdRS70xfc4KovwUy36R99WVLuZiSi8MCHwDTR21cxqkyKRqq7BPjY2DXSGMl6NLJJctYZkr35CWigXFelvCAzwlOClvFRRWJ/7ZyOc5u5fOpsyx+/aMkwOj4DxN26sQ05rmbqQKqAlPSCi25tQJ3Ksk3EmuwkIeQvntC2sYtyu3m1gLSU8t0CkW4fBRe8270HefEi0y/rvVFp5rOMLbNm6m/4E2rKfSavcHd/462ki45h2K0XvTNUFSJu4TwgS+6kEMV1bwaDfbMDqvNOBtxAv60O8nAByyIKbttvEYHCuMtVPPI+M/yYEhB+tW90anZAAWfwYqfejYpLCSp4RYVjLjjBftGQQebJkR+uA+8+YYvaSZ2HdTWNzEqOqxJhTBnYhMns4zm4SiJF/RuNMBBLM9yyTOchCALqPuMLOLDKq6SsSdC272yUuc0n0VA7rUloo5c9y6S2iVf3RUlSnI1N1W4w0PXUxVf3aK0bt0JWmbrOgzmj76Y66m0TYD+eS7wtDRCvPZxrNDvB/YIvpQLQebzAH/KNEKN5efiT9WFe+/YwFNFdsiiytW5mPzptNOAyMm+hnv73Hm30ys+IOUinW3FhyZf+zprgobJERFjE7T8rLSVOCYpVnZVjbl+sWL7wfv9ImkfS22ssqbCKQMCX1iMzX+AeI6aXE4mHaShbQlYutQKr4jBnwKSdexChxTDYhE1WT/WPLJ8odqdODcNoUQG8jym0vV13gWYkd9gC5pTrFxcLHJ+WuoMrw7wY4+nG5XvoQrHBE5Mjm7adWYtBxxO9e3bnwCCm7MmSAIi+YRNaMMXqHzGb/bwJ0UCYIYiNrxcOcUUD1d+ujO9C/
 I37hBCcZ
 h7R+I9TozXRIaXfglgyqb5KIkryG6veN3IaGi+VuRO0leTcSdE+OKhci3JC1N2pb9aykopcx1mGLw35t2sjw5gx1BLfrSHpWHhnAE3Wob9WGOPjbKPx+JOb9CcwICXaa2lcCGGhD4G+lCg863KDGy06VjqGveMSH7Zw2cd8YP0OjOaEUYpVFoau1J2zW95S9o008a+mMQ0lbx9EyLNAHfRdZGHTSpWIu+glkgd67o1HSml5msHP7bkmOsVd3xRo5aZtM4ggqcoZHFGpBT80Lge4ld6uODd78P22gKd2hsl383jupAv4h9zjOn1tMnNdIW/TsB/o1f5ql3IOSCbhQOBT0Srm3L3zMCCnF1xmqwCT5zr4xcXskjLY2uKQVbrVfJzNlS4oYjv0Km/Espa3ZhV5CWL+GEVAt6NlH0v6138S58FzyfRLovlGcnt7gaQ/ZLOQj/PzQKgJMMu38aNd1VWirMgpNogphXolQWbRnxrV+Nn4/wr0cIYycQPOhdssQDjV6IQRjXqPl9Z1CaQJFkdHsa/8M3w07frlJEQkr7r7WCHbvsA/COz6OXEehBNo5yZpn2Yyal/3EExgykNJS43CuP5WelD5hcv16+0XZPdoABfr/pvwkGq5UCk26bKYlR4vYDUXASDkGBBlrVRY7UV5MrUqI7inbSV/T4//HgkmeBZkUqF7c3DRXDPKxwxRCiNW5O+NGg8D1ELf8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On 09/12/26 11:08 pm, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> The panic quoted in the changelog is a latent NULL deref in KHO's
>> error path, not a direct memtest fault. kho_memory_init_early() leaves
>> kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>> free_area_init() then calls kho_bootmem_overlap(), which dereferences
>> kho_bootmem[i].
> 
> Yes, you're right that the panic itself comes from the error path. That's
> fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
> series [0], which sets kho_bootmem before anything in
> kho_memory_init_early() can fail.
I hadn't checked your other patch at the time. Feel free to use
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> 
>> So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>> NULL check in kho_bootmem_overlap() alone is not enough because it
>> leaves a stale count behind.
> 
> I still don't think that's enough :-) By the time kho_memory_init_early()
> runs, memtest has already overwritten the memory the previous kernel
> preserved, including the handover FDT. So we should still make them not
> selectable together, especially given that memtest= may be carried over
> from the previous cmdline innocently.
> 
> So unless you have any objections, I think this should still go out, just
> without the NULL dereference in the commit message, if that sounds good?
> 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name

-- 
Regards,
Mukesh Pilaniya


