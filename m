Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD044606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKq6UBzz
Received: by kanga.kvack.org (Postfix)
	id 671FB6B05B1; Thu, 17 Dec 2026 10:43:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6496A6B05B2; Thu, 17 Dec 2026 10:43:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 511546B05B3; Thu, 17 Dec 2026 10:43:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1C39F6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:43:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 73B4D16023E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:43:06 +0000 (UTC)
X-FDA: 85553893572.24.891AC64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id BEE65100012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:43:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QKq6UBzz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797522185;
	b=QSQuH7oCRh8BHq/aIogzqrptjA8O+czrmeyuJIqdqlwrgAZg4DlaXuDzrOmeP4aSmH8wNV
	i4cXZLpc5VPG2iag6lneH98OHg4V9bnRJzAFs2eO8gzC0zv1eC3rOU/cvAzIwhinImy9qD
	CSb0SN7polgEPGr9nluiyKqeL5RCua4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797522184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sPhDjasE2VKOfOMW/lI3obh9UCS/Gpim0brnZVybuYE=;
	b=LgguTEyc0vnMxR335oIiO3JkB4hShSztuF9NAhkdaZHBrc5MahVYZW6/km+8YBawMsPgXn
	avyFCy0sd8hUzlNWhvFVAkQ8ZSOBZRnXgxIVkk1Vw2lzjlNq9r9f3ZuDbFVve+UJ+LXecB
	zZPpguyEjOFx8WGtImLcb0N7hVd6F7w=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QKq6UBzz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB61940C34;
	Thu, 17 Dec 2026 15:43:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98711F000D9;
	Thu, 17 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522183;
	bh=sPhDjasE2VKOfOMW/lI3obh9UCS/Gpim0brnZVybuYE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QKq6UBzzcBh712gjIdKs4IXl2fjxgQyLDqT6/9bl0LY6BtexPYsBx3wri1n+Ab4O5
	 5CMQvh6dpfvNcCZ6yuN3xZ950h9u9WZ9qkLrEfbEPufbt+9RFEJMpAY5cGLj2Ucpc4
	 bLQPBaCC+N28mL9VibSELeIbYUSy8XjP9VG2FPyxvrwRoUqp02xEAAjsmA0mSoLYUY
	 n0Avn2lo2UbWX8ab0lE+B3V5lS1JFfXxglRLjg0dOUg1hxdg3BC79FGv2Ffbk9M7kf
	 GfWlKLAfEt7+9Xwoi9sWwSTu+FTu4t9lv4e1fQr7K8MCTmhTqC/WdOPkqZV8/SIOWw
	 MQ8JqpQB4YPbA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
Date: Thu, 17 Dec 2026 21:12:46 +0530
Message-ID: <yq5ay09nj4ll.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BEE65100012
X-Stat-Signature: 8ewdu1xpserrcar75ijss13w6ejedfis
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797522184-306386
X-HE-Meta: U2FsdGVkX1++8SEgL0O9Y2DT+Ux3ZriI3J12iRSeQRdYEUxkM+xW1ESj/ONxQIMZhgV8XQ/QegHDwn4dzaY0qOrWH9bT+CF1lkWT1lfafrXs0awIakAnm9408Y4/06UaWtzEfCrYaWBM6At2PdSfcr4C6bSbgNSLeH/gW4w4rckMwfiiC+AlDzIYYVjOanTtSsFIEk4OamzK82OisCof0ae5kSlyGPZ9gQbCZMTeKoSlX7qmQzdlRjG9oEW3fR+11SCX9KdJSbfWdtVFeYYopkYaooZcB19KGL/eKo5mbzwGBTOAWhUro8k1Io+KqdWXMk2rCcN2I4+Dvcy2IBd6cF7t8uet28vFPLlpvt0pIebihEJP+eC2Z6fw6aDG0lsIJ0Mv1hSE6IYUXJ9HIBOm2mbyXyXSvz9+dWRW4FRcwzmfq0xM+k46S8Y6x4GzrVRJGE0KUYtG2+lMqSOIbRkp/aWPO2qSOCUHHYgn9y+f3BolntQw7lTtW5JnxJVGxZ9OoQsxSQGfXNe6mVmOpbbLKTe+M51XbRWHFg26FYYGxkWrxNtrwscYnlWZZqdrvb5HVDo+r4d/m9ZgB1uWkRX5NASJG+vIn+OwpPlL1S1Wo3CsRiIoRsGT93nU/T/wh1ZVFCnlp9cLmFzMZxgevwihqkjgibF4F/BJdp7oGKqqC+J33c66SHXST4QP42EGQG28UhDHeNSUvPGx30caAn2/nH/8MoHp06zuShs38SzWOFw1/rSg3NjMj4pfZUzwMaZtB/VkdZAc0BJg9Ci8kjckayjG5Yzz4JvKlKxLbEIPsKblsMXMgEGatgRWnD6oiXxjZajRn3ZKbbU1qOnHcSHptD9/0Sn40u252MdDMyLpNva0jPRfo3skKv4O7wAACZHv4tQN/1AAK5bqrcI9tS15NYjhCQuqjkvyeqfHiqa+9XC7GxLQp17S6ZpFsWSMSZBnv895YeFpHS1D2r5kLVZ
 P9P+50Ge
 1pvI38RQeDaU61iQgWVL2qpiYqD08EesgIdgfc23f/0WALpxBoJmTLSB2ukaOEIemhCcV4DbGQiEunXb8MA1Rnb1dTQ18bsYtIaXPgdxf/JMlyTyKy+MxJvRUchHTwKrTYnXghUEP5N6kflALGrfPaUece8+5EdNUM7dY1mNp1dvOV6QIGV0/jj0pSosYbR2us5eTDRIMe0qtpyX/omvoDlz3CCvFLL4Hbyb1oGAdpXvJN7KHwcpjMsXH/FhcOJzHp8soxp4ddsperk6KnDlhkBse6EPBMXQp7iAbzKd9UpVfFsijdSXAyMLHroQ4ZHOM+NhJKt3z2DDuPyU4VvE8eXYLEqF54Rg1nkucYUrhdd49LtY5aVNq6ylJORVhz5SsaYl81dQbQyZBFLhoQGJhu9deDHM8SjvdHE8snc4iEOw9SAj4ie3d1o6bW3kEIQhVE3etYz+U4ysvRfh+2wflh1Cldg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/16/26 18:42, Borislav Petkov wrote:
>> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>>> I meant the CoCo firmware stack. As you can see from the existing x86
>>> callers that need zeroed memory, they do memset() after a
>>> private-to-shared conversion because the conversion can modify the
>>> contents.
>> What CoCo firmware stack and what does that have to do with zeroed memory?
>
> IIRC, there are SEV (or maybe it was SME) variants that don't hide
> ciphertext. They change the memory encryption key on conversions. Reads
> after this see the old contents, but decrypted with the wrong key.
>
> It's not quite right to say that the conversion modifies the contents,
> though. It _looks_ that way, but there was no actual write to memory.
>
> TDX also _must_ write to the memory as a part of the private=>shared
> conversion process. You get machine checks without them because TDX
> endeavors to hide ciphertext.
>
> Aneesh, I also think it would be a valuable exercise to collect all of
> the "encryption" users you are targeting here and explain what their
> properties and constraints are. That seems like excellent cover letter
> fodder.

I will do that as part of the next iteration.


-aneesh

