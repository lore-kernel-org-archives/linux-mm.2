Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39237606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgjI8Dj2
Received: by kanga.kvack.org (Postfix)
	id 0F38E6B0617; Tue,  1 Dec 2026 11:38:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CBD86B0630; Tue,  1 Dec 2026 11:38:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F240B6B0631; Tue,  1 Dec 2026 11:38:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF23A6B0617
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:38:05 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DD2B880F37
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:38:03 +0000 (UTC)
X-FDA: 85495971246.27.BA42205
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 32D5E40013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:38:02 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XgjI8Dj2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143082;
	b=I2+P+faSZkzX6WdlbbtpJMG5ziwMmHanc4I25IzLUAbDvGfFgXyb6Pju4rq3kk6jCNXI++
	wIjYlXJy1i+tdgy3q6pXVW//prbYOP1BdpXRiwZgcK0T00GkhoSeEGYkGd+OwdWbibWpPU
	Fbz5QMzfWjCt5Sb0m56sLZCGRi0U4TM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V3JZ8bdaaqxtUFWA4nZ4xdzaLgGlin/gELshMDA8jXc=;
	b=hytl67GlEE4rrAlD70tU9Cr3UTbWvJliba6HhRppG74UCd3Y1gfuZI/+BalUCn8NSqgJex
	WWP2ubjk3VfrSX9CauOh6DoGaQnwmtTwMgzZrhtY5nEQ6xmfwYTLrTv3sSsWb5d+NZHgg1
	/IVJDzSF9TAB72jcSiLMcmzXwiabSco=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XgjI8Dj2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ACEBD621E4;
	Tue,  1 Dec 2026 16:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C6F1F00893;
	Tue,  1 Dec 2026 16:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143080;
	bh=V3JZ8bdaaqxtUFWA4nZ4xdzaLgGlin/gELshMDA8jXc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=XgjI8Dj2xKAKOzeeJynacq1xSC+S8/ntb/h7SdJsk5NHAZ3ynMMbS2wzvc24VZ5o1
	 +Zil1PNmOZB9c3VkLOMQVgBCJfC0iqHN2PNCmhsjqeiJhbdaTy68ytUy8p7SrNaoam
	 vZRsgR54ZBxcR4KKXpsEC09dwpsLtE8nDoJmakYJzuKqXbzGKbKODS6qPPkegisg4W
	 9dOsdB0sHjPuWiqngsc19l98KWN+bJgIduGjBIR1V+TZ7RkVndAEB3paaHh75DKYll
	 YuUjZnAnYuU69+eDl9GFhn0bie8qKe6xVW+DAsz+vSIF1Q+drB7FcetUD6duPgbZiO
	 bhqPb+fBJaoow==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 02/13] mm: Zero memory during shared memory transitions
In-Reply-To: <c6c28dd9-4312-4b2c-9809-29c537418df5@intel.com>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-3-aneesh.kumar@kernel.org>
 <c6c28dd9-4312-4b2c-9809-29c537418df5@intel.com>
Date: Tue, 01 Dec 2026 22:07:38 +0530
Message-ID: <yq5apkvl3qjx.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: brn9eyi8rkeqfzxwa3fj49s467yrrnxy
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 32D5E40013
X-HE-Tag: 1796143082-466629
X-HE-Meta: U2FsdGVkX18SpR98pq57oajqBqt3tQ21xkoiDHhIOInKSCT8b5vdwoJ0yCp1lbTLUBpK/LqkB0KKU0Bqnpqb/F/ah1LlNdqlyNyq3FkLEEFrv682V01rUcwMOjdBS6EntLJ6zONzSt566WpAlISxZJPV8WS6sRZpeAlCMbI8hhAz63rZz/zl+B24FjSO9lEDgd2yDTgMS4n9IijGp9Mr9icYpHvMI8WlYl5/yC19YChAjo+zSiyaVC0McM/edFGBXgV2RkoSzLAV48nk4J5ITbt92DwXzoaNiaxZX0vTn4l4mldOB/ehaJaj4tG1RWvrEU1uarTcrKtQnqU6ybe+OnIwxWJ2IM+YQRD/nYZMjXzoi/S6EVbcCqLdejlqL1ld/F3HWlLw/JqhZvgz11EcYA6TRquPclsNZV32GXQbBlHM/C35wF7J9tiAC6icXKTkKKuzzXE3A+i8zfidT3Cxe0+WIc9d7Opesvx18A+lGra28Z436aH5IrSOYUUsyaZP4HuTr+6Hy9YRzh18/TQytQ6tTS7iku4YoprVrw+tQAah9WRiJK0r8QMK+dKN4YK+kccN4OVkyfb3Eqr+E96dVApXDd3TiG/jTwkqcT0n9Nq7v3D4KUsU7lc+ov+Rt1LnKRP9mhcpzR8rLdfNXBasclVst0AfGi8mO0Zsigfwwv+NPzLS2bboh9sYoGn6zIFTjARZKWmkC5CS/zLHVCPqH+vLeRpBzXeeyKFBTCNucCelV2aMYza79GtrDJjh1JumB8cfw/IOxLUhkBXMhmuwo1O+FOLmocIJPl9wrWNZ7tqzlP1qii0MQc1ybbPPyx27X0uPgUtC8n7wcBmJnI8KUrWoJBikpjo1D8i8tDE7ByHDjHi18qikFqN08CynIjK6tKt/eWljewrLi+eYmDviBzjzpqAY85PJvwKtM6QgOWBbDcyQkszINQkNYltCnDqxRT5eOrQhsUhWuw7teXl
 D6fpfQJS
 BuuG+j228/ThGbY1eCwYVv8GLsXI05acCAatIVKdt5tvsdkVg4nm+zAfZkM22DVbb+6A+V5cjfoHiPKxklecIQaBjKLUjijxZZ32Zo4g5PMa8QR9enGwUb3OESVRftE5VerjSXcieSnh9/YTLFxKkRjGsG5QZIdQ8r3xxc7pYCe0PTLRbzZTvGCCfzf+kb90yZdASjgkGxHvrXGmzHMqrPCXzXRnTSrxd1dTZNgfkLoD1IKpxU5AQuO10rnhFr5VZOcaCKMFFBrDRJy2JLnYQMY+1yFhuLJyEt9Qg5PBHfE0DvLm+K7PZNjxvpAifWQFKCJJu6fT0Xbe1SFKCu+GTxFiOfh9ad6wrtslr9c38EObUQRaCFfxYQj1rW4qBRTHXFvqUSxa88JFhYgSgsO606SIMmhTY3PEX7MJzEu4PIMTjsUzdF2xNHxruvqGugTpCSUZIo4aMiqO6q4BVa0WETM+L71SMvxwQwE9Exy2FdHAF6K3CBUVZe17Xu/wkb86mdMkHjOf7x9miltVo0+2W5UuqZshBQoZwXyWH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave Hansen <dave.hansen@intel.com> writes:

> On 11/16/26 01:11, Aneesh Kumar K.V (Arm) wrote:
>>  	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
>> -		r = set_memory_decrypted((unsigned long) hvclock_mem,
>> +		r = set_memory_decrypted((unsigned long)hvclock_mem,
>>  					 1UL << order);
>
> NAK on this specific patch.
>
> Good idea, but this needs to be broken out to do fewer things at once.
>

Are you suggesting that this be split into per-architecture patches?

> The vga changes, for instance, are not explained anywhere.

modified    arch/x86/include/asm/vga.h
@@ -14,7 +14,7 @@
  *	On the PC, we can just recalculate addresses and then
  *	access the videoram directly without any black magic.
  *	To support memory encryption however, we need to access
- *	the videoram as decrypted memory.
+ *	the videoram as decrypted memory without clearing its contents.
  */
 
 #define VGA_MAP_MEM(x, s)					\
@@ -22,7 +22,7 @@
 	unsigned long start = (unsigned long)phys_to_virt(x);	\
 								\
 	if (IS_ENABLED(CONFIG_AMD_MEM_ENCRYPT))			\
-		set_memory_decrypted(start, (s) >> PAGE_SHIFT);	\
+		set_memory_decrypted_nozero(start, (s) >> PAGE_SHIFT);	\
 								\
 	start;							\
 })


The VGA change is an API substitution intended to preserve the existing
behavior: set_memory_decrypted_nozero() avoids the newly added memset().
I have not audited the VGA-specific memory encryption handling in detail.

I had intended the updated comment to explain this, but I can also split
the patch and add that explanation.

-aneesh

