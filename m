Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6917E606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cRnKCb
Received: by kanga.kvack.org (Postfix)
	id 7FC306B00EF; Tue,  8 Dec 2026 06:52:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7ADB56B05B1; Tue,  8 Dec 2026 06:52:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C36D6B05B2; Tue,  8 Dec 2026 06:52:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E1D286B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:52:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7E7F41C470B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:52:11 +0000 (UTC)
X-FDA: 85520652462.08.56F88C4
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf18.hostedemail.com (Postfix) with ESMTP id C8B411C0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:52:09 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x6cRnKCb;
	spf=pass (imf18.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796730729;
	b=z0OjMxN/OsFku5gpQUDtU6rT1eK8kq1whXpzuY+62hXUczHETxzT+cyDwrhDhjdYhA0wKN
	iA4E9Y5SI3tP+2z+AUh+AC3OKORJOOSY9v8hhnT/kZOTuHYE9cLFnjH1zmrGw/ndJZZn4Y
	/lB/LrmFgaHK+ZdQfgw4P4jIwxC321Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796730729;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
	b=VrycG53jCp/Cbb/ucHEvin5YDWi41k3nH0F270JAMubJZWKo/3rlZQxZGnP5spu2mBteYd
	yKpYTf7KaHyCv+2eSbsyn4zTQYty9IngsLfQJP6sLgXOXafSeM6fCX6MbiH4PQqFEV50QG
	V3Tp4cEiqhT42+N35batiFyb2Ox15GY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x6cRnKCb;
	spf=pass (imf18.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4980135c88.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 03:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730728; x=1797335528; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=x6cRnKCbWkBcYCg5V0R7OudtE2yALkdbZHnxronpyN9PmBZn2Y+DPlyHK1k+Ihj+gK
         Ep75szhM7qp6GN/0aCI88mbuL45zCbTXzbwwB0U9XioJSK+dYZGChNWr9nVFCOAMHqou
         69jvlHHT55HiBwA5qDoOFrcrfxIlRMMQaRuMTlJG508fwDCWeKj5ubFFXgKzQuOjTGDT
         1A0pYQCnRdnVhbMivRMMjNxa5IQW+vXXBjSrLkPkFGee/Z2SZKdOpGnc0gbKFEtwjqZE
         J8J9KtGewjbr42PSdC8or7/utWJ5gihu6Rr+WppEuOE5zHTx2mj6JTP6kQ9U/yG6CWyR
         OY7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730728; x=1797335528;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=kCX+IcI7AuHemk8lFJVHh9L0aLKbtdxcg5nh8CxkMib3fwIEFDPTnp8WcbZpHkUu0a
         oZX58f6vAepuY6/sOC6qRobU7WG+Jq2omlC7d9FwdswVzHWCH4B84xtjzJ5ljUVcZLXU
         UYV9E+3zKrbmkEUfmpvowLUXU93+UnJxHmkHvWqKCqlhoNzYeLOvPxfhxeZ+lOEnJ/0x
         NPSM85xxxCqNZLeq+6UXVFuGd0g8xBhGnD731cxtRrKUgbo+drgLt7/rjLeP4HjkXn8J
         0T8W1y48gr8H/diyXkxI7NG/Zv2zM5gzaWEFt+2qCzQabPUSQoaJVz6KZHg8/pAi6HQg
         MnRw==
X-Forwarded-Encrypted: i=1; AL+hErHW0yl6wV+WHnU7knn4p+cR3A9ebnUgD0gBxQyktJ+ZRBIUiQIUtUnXlDkPI6a6fjYqa0yBJZYgXw==@kvack.org
X-Gm-Message-State: APuU4Z84B7xadNAe/qkHLh4uUl/v2XPs9IcHnXBeVAW1j5lKcGoUl0d4
	Tn+vKWI8k4jXKg0DWMrEuJqwajw+SdNVQJ3IgO8+6+sEqnhd3MSj8Klu
X-Gm-Gg: AZFdTZdFSzhD7yYjyY+YDZZdQItm0fOuLEuTPUPezFJxS8iPxDKKO91yMhVct/jkYZr
	P0HHLyD8RvxAeWgweiiPNydu0WsDZGWStSxxNkzX8FqVweEGqpTsZMKLPbo0Lf6PyDelZXnaff6
	hMcb2euwiMfNWe+nB0s8GXGeE97yMEksne27S87X7xLyXw49IRjKMxtUxPsvZvV31NAfJy/91/N
	Zvl99Ca1SQtQ68yrd9HJH7R1XZ5XkygcBw7GBWIfJO2NCVdiuYH7o1kSxzMlD3DgvdmqFKQtj20
	TgHCAOcYk8vyUMcnxWkQ9v7S3zUaoxypVBFxdxKIPH0Oz4FqTuWNmO0VjR43ZTMPb4vGiOhPtRO
	SwEXW+D7isoS64PH3k/Z69oRs5k2BUhNNfdyYtILYh7UAULIFKb/aOa8Tb3w8yV1EiL0OTqSsiJ
	FVvg9QvERoqc0Sveajz0HUcva9GxzwcjOf+wFpyGxLYH5PJ6CikXz6GR2yqrTGvSfAbSac+ytZ9
	SNlKFtVzuD0maI25lY/mbSwcJpUxOZS16ZkXmJpM4aaT3v/HJy0AGDhvkTvAJyDIabAm3zXbLXj
	sa3/5Z0rjjVY7h9NWc9g/cWScnY=
X-Received: by 2002:a05:7022:ea55:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5ed0cb45emr5530205c88.11.1796730728236;
        Tue, 08 Dec 2026 03:52:08 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm44779157c88.6.2026.12.08.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:52:07 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <aw7bdETexi6sYIdb@gremlin>
Date: Tue, 08 Dec 2026 12:17:12 +0530
Message-ID: <ld60uv4f.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin>
X-Stat-Signature: x1wyn4d7dcpsfhx9r9kf6i8ubdngczsz
X-Rspam-User:
X-Rspamd-Queue-Id: C8B411C0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796730729-7292
X-HE-Meta: U2FsdGVkX181/dolH3hP7+2WluKv0W6+5XdvojqdTqyG1uO2q0IDXgXgfir/yi9PDziYTrvO2NO7F6W9Cvt1MM52Z4TTp7B6bayFb/tQ71SbxJn5pEnRGV4YcLMdPKSi2GNXilAWU26LpXlsBXDxiB/DtCVhV+fK2jWlyXPlXYePVp7xTzD4K+f/61ro4jolk3nQRDTvBQ4QDgMU3JJtTbG/dKO2iHoDJLjWze9/9DKWRz+xV78HdpC8bKQ58QftCuN7WfqmDFypWCAKQZroq+zj0MR90kEASD1qWAPHGNlvxNzm5EGwoh1A3vRuZbIHos2QBL+uHRJzbtnyzTQ8NFLLDfUKxg48u+UceDjKTJKxn5ItmHLqDCb3qLV9nhcnSHBANbOdV7/tyhU7ahxAcap2FvMzMz3E9Ri+W5PhPtOR5qBzqHmfHVbSmmI674u05SQ3680dj8FrEna8aB0xN3rlAqb4LglrQJJwXZIgLcqNcKb95xd24kkkjRn4+EmZ559NTDjRakwrSky1tJlbqy7jRDhBXuxzVAmDjBP7E1rTrjR1SxhfZvoatw3Q8/YWhCUfClugQh91DWkXR5hGXb6PD8KsX4zVbmPXWjiDxG5UyoldGod1pc3eLkXA9pi6+fG4DyzOECIc6sYXrib3MGfcT1g9Tya5M8MOlHMxiKoTVwHS8Ki5TWDudRsgu2UocstGu1eR6IV+7FLk/XCv4OKNesrKwPL+SWT0QjxbDotz+rZfIwLzI6djXdobx7WTdzfzicrSIoRUCCbF3+Ai35wHELrfijM+20tF/mL1QzK3IJuAIkjKNMvuL7wPKJQWdwGnZ6FmXNbmciJ9QRJRuMN/NA9sPyLQ6bEUEvidSqyMNhZUUiis0MfJkR8rsxTpyyiHcaVxdmFHJPtIP06d0Q8lxboeD1i7OxqB8rnLZQNN3kELRIVzGMAdORQoYXrQLA9ftrVst+ZNe35m9pp
 Zor7AIep
 6IBl54Z8lp3/q96KfSzoCk3+/f9MLU87gYTY3Pc4wJt35cXrwv34eyhjSfGJUJJ4G5/PG1ZHl+id4AGCwCWUhg52Hax2TYpVyop3s41IKI5JnZReQ52NcqBI54HpeKf2F677ahrmXsnQtrHlGpTQyU5QB5IFjroHS0HLraStWUWlgFSHEA7vAAs6oovTiz7rSlBc0/q/XXS343zai8gd6auSIQze85CiC51MS8RXeAhFXHb+qfyo8yVGNvzQCXH5h8tlEiKL+2HuXGQopEoDilqRo4/VjCL5iOWIEkhmAe5lGAAGT3yGA7XdNut4wzcP5W8Vj2r5JDTE9oNFPB4B9OVE5GdksvmXbrgTWguAgwCndXZn0sW0m9x+H0WiNvAFM9wH+trkTKG/kt4fFx7WdVlu5csCHXOVQToIDbaGgl3sa3hWFYi9ta29njtKqBU1tFJtDaL9gLBLNb695WuUydGjcZIMdXm6K53MazH1G/7aOowRdydLCwWjoIUAL4SufI1AmyNrh/1tfRljU3EN9iJXrrnptHgvJvBnhSyNCuo2Cs1CJI8Q1++avx0lcBGeQjYsWCCBQte5w951Co/Eu8CpXUBSf7bVG0+3XQ6i0QvpIWLW8gp+wo+7sC4xZVCv6R0d4W5PXFrqV8FNm6dllKON/MGDMnPiq60pB4yEUqxVQOBr4X8cthvG+RDo/TCzTtM674TI7+lwO0w66iJF/MspnULWfJn4STTd9ZpbTbXIzoZyVkREcrMLfbquAyw9PQntONJFewssoCEg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


Hi Lorenzo,

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> Pages of a secure guest are moved to device private memory with
>> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> memslot is getting deleted.
>>
>> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> IIUC, ksm_disable() was introduced for this purpose itself in commit
>>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>>
>> Also, it seems there are other existing issues in current code.
>> For e.g. The current code can turn KSM on for the memory the VMM never
>> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> it's memory.
>>
>> Note: This was spotted and reported in one of the series which was
>> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> powerpc has to call into an mm internal functions. Besides, this is the
>> only remaining user of ksm_madvise(), outside of mm.
>>
>> Let's fix the existing issues and also address the reported concern.
>>
>> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>
> Thanks, PPC guys should take a look

I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
But yes, will get an Ack from Maddy on this.

I was thinking that these two patches should go via PPC tree, however, I
guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
upstream yet, which can cause a merge conflict with this patch.

I can wait till -rc1 release and then rebase this to be queued in
for -rc2.


> but I love us un-exporting ksm_madvise() lovely :) So:
>
> Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>

Thanks for the review!

Sorry about the delay in responding - was on travel last week due to
other work priorities. Cleaning up the backlog of patch reviews this
week.

-ritesh


>> ---
>>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>>  mm/ksm.c                                    |  1 -
>>  4 files changed, 40 insertions(+), 57 deletions(-)
>>

