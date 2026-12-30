Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FEBD606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5dKYnzO
Received: by kanga.kvack.org (Postfix)
	id 26DE46B05B5; Wed, 30 Dec 2026 10:52:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 242CB6B05B6; Wed, 30 Dec 2026 10:52:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 159626B05B7; Wed, 30 Dec 2026 10:52:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A7F6F6B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:52:00 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1469DA89FF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:52:00 +0000 (UTC)
X-FDA: 85601090400.16.5B785BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4DA974000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:51:58 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U5dKYnzO;
	spf=pass (imf01.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798645918;
	b=v+8PdTA7Q1Ozki1bWxCwSGOCACANc8q8DlW1bld3+5lUw88pOj+tQZUBV80BMysuI/9XLW
	4n9vo3vGqRnAnJodpLqKzgq130BkxaQhDACSDuE943H4yOTkHiwwjyU6Kciwhga5bO4Eki
	zONQs0C3f52exXIO/Y3bW5jv5tS5qOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798645918;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gJBa0BDmAwGkHoVU7MxDxqiKRa6bguM0KG6hXvCGbxc=;
	b=n0MVy1Qjp+hu0a5OMWDTSVOH0EPNZ5XwhU4WmzlDCXUxFsF1kNsj977SnTyo30kZ/koEuc
	jamwaBlrBQBd5aEodq6KF6TBxOE28RYy+qREN713VSzrY1xIeddey5/abMSJfTzPE+XNik
	adgiziVGRIRxS6nrsUSEJR0jFMEmFfI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U5dKYnzO;
	spf=pass (imf01.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47EAE609F8;
	Wed, 30 Dec 2026 15:51:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7450F1F000D9;
	Wed, 30 Dec 2026 15:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645917;
	bh=gJBa0BDmAwGkHoVU7MxDxqiKRa6bguM0KG6hXvCGbxc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U5dKYnzOuFZj5VpWUGtUV82GlHXGq1eQdorTW+AfgiRWJIQTitGDBtrr6DKvOLEmz
	 6dsIzMSEQSJNjs9Aga8Fm9Z8zi312Yi2xV2GVLknFmTNk8rf3Ucf32W5AZJ3j3fvFm
	 /LE7JG/2czDMNl7l8nutRmB7idOxnd1XeNNqYUI9KnJjAtJ2YxBLrOgFB8VVRClza+
	 iE3VPnLFln4GrhmR0LUvWo4RLaQS+hhdU81mXymeO1/8t+kX70USwUSuqOKVBrYjp0
	 /IboYwdeG34BNcKjJttQPkHTabJHqkEmTG+qL/2X0BqaN80GyC0LBeDnc0cwizYi5X
	 MMTbExS8uHLUQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a
 value
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.15821874751270080741.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
 <179861776034.2345675.15821874751270080741.b4-review@b4>
Date: Wed, 30 Dec 2026 10:51:54 -0500
Message-Id: <179864591419.942462.11589336095605352372.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=4VOac0RX3jorRdbWQNZVN4Dp3hHzyzBFke39nMFDV9g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNSiawO3ADrW7/hJLs70NaX4eEGP9xAfk6uUeH
 10Jr8gfcfiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUomgAKCRC7dyhM23N6
 3vZ6EACDVWi9mSSeNQPoXTug0MoVSPaenMuRIWjNK2oshEF0rDY6PbzSkBkpfApu6IzvF7jccJ7
 SFunXqFI2vcUB2MkSGeLhVGOUxNZuqdQMMKRNq6K7AlZPPZZNaqRBsOss+cRAc9o3gZ86elc9Zs
 C8UB5G79YUra2q2r7CPTBKjz7DIZcxxPVIeeFqd1GtzTmt5FQVV3j9LjSc6VY0PhrnFY8q3m0OC
 ZdmtbBj17jw4m5BE7exDabeBryZGF9zHxIz2F4if4BKddS+3MQd0Qa+uPct4kxt4cEWRRNSH6jC
 V7UMtTQoHJe5DUJ0+5PhWnMRRdGb0hEVtTO93CHjmKgupPgt/X6WsgD0qgmsoTMagwSLLQRvf+L
 qFpKAP94+QEbj6uklksg0vK8/TKkisjZ/s22Bmb+XKsUgorJs2OU8xHSFLkQSoSkaDuPJKt9Oz+
 IXuQdxlEboxSzQvh68jUPORDRvoMKuklTuOBB9acLPQIsembrC+KzBVKn3rwYuIEhK4ivUV7MUT
 mdfoZbiyPvXjeLiBcqL9kbcWk30RyBU222q57wCG8GXznYja+dRDEZaSdxQ+ZkyrLBF7IA1S2pB
 xlSSDkg4fKi//p4oA0kTeJGbfeDthto9gInxzR3cportplqCSntbPXjq5yci9C1Iwa9y1SVtfUe
 t/bj+FHzY33VQ2Q==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4DA974000E
X-Rspam-User:
X-Stat-Signature: akd7knocwozoeg3bs7hemyh5yfdsn8ng
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798645918-324548
X-HE-Meta: U2FsdGVkX19YPI9GwKMn4PlRn22SuQzSVu9r1Tko6Hf42QzO+HRU0QBLpYDZncoqdLb/hN/VQRlm8A0qONqoigzKiibPZ6zJDj024p5WvAprFp//izJ7k/iY9ANI1J/onv+9Ujg0p20S+D/P81aPnJWdsV4W4awUn8OyZ2qbeWyucMissXyhjeYJWz9o4GIeeMLZyr5RuvZwNcewxFU4bmK/G85d3Mh4SY+8hIpoIjsazx1O6FwRmbizqq0eHUDdw1X3SP0I/REZeYjKyDwY8k6qae/kPxFckj0/5ObyhmBuEFL0orXYHn2iu0tzz9Djnq/3tjmX/HzoHGOOSc+aCXzbNM02H4f3oK3svSPgYzvYBuG1S7D5RrmjqvknpxDaK1TjRBG35hxGdjJjsxsohyvVYYXxXLJTV0buS8p2bKM7+a/amYsYDmR1iIIAoquhOvji7Tb780JKSAGbheShX9IaGZOTy6YvkloF79/l/NzOLmkHVdXRuN1HzqEj1ZLc3ucsaGH05wGALDU0uWFlL2r1bXRnf3mkyWBBtrtU+aPD04eAa0jAG1+xE7Os6/i/2ktGxFRN0GQ088GMYRKq3DMKDqMd6MV2LD/meRmiiWUCkjIB423xuX8wL72B3cmOvhvtaZz65odmLwSPJ3wHN8gCZT6DmV05Su45DGB/BpuU5f8gqBuel3hQinKai8CmsvZ4DmLApMlRLdsVh8u6c5nd9OdHLDADyUmeY4wX3SXMXDIoplhthqxPAHQDPbDjyZvQRUvkcw7L/1dcsnqlUAc7zI1vrbAEem6CcceKZ8mOqIUTiFgKlIs0vEfQ3NZAFHCkVYJfiVtofcyfbQegl6KUzp4pkPi7+8h+Nf8K8cHkgmrJRIFBbE9snjywX8W0YqWkmSXTqBrj+Pgs0qPJEN+MBvnkzUJIPvJ9F4X73XBoFZAFmCv/DszpfxdHACUCG7byEZJiQh+S9eSNZVo
 MDnuew3w
 XStL4AEhD9DMLFtGTizy6bbvl9zS6WgwzV8/S1srbIMg4kQcRYgliKkKgF9RJnCHW0XHyYNAWbN3zEF6cAkKfgUcx3fz6tbXq/xuwOpNKK3vRwpzl/qW+C1t7hqT5dcZ6IBaNIOg/S9Huc6O8Wgyy8oMLOlz1vuK/NfNl1JqZPhwINaahw/qfkTqbwuc1FO4kl8xaN1Jopt845EzQ+9VRrz2HIDdAazSmWysDBD8+OyNJr2dKswx1fcUSnd/eKYeQ/8x+UEeMeXHem+uRXqA7B1GvinraNhZw1iIUjfFpVMddedCE1/iAWFPavIPd8st09XSMRyRNCgkNXgOdijD25nfIgO4uM/BVZXRWCz3T0J08TnCCDSmvALv74pkzIeMfwBIc+4PFDQs3yvNuUzm1L7jlydaRDF4FtYpgPDWnKN49EeAR5QUZdADMIgKWWJ66hvkfkQFsj/TEbpawqI/z7tVAPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > A bare hugepagesz or a bare hugepages after hugepagesz=1G causes a
> > NULL pointer dereference in the x86-64 decompressor when KASLR is enabled.
> > 
> > Without an '=' sign, next_arg() sets val to NULL. parse_gb_huge_pages()
> > passes it to memparse() or boot_kstrtoul(). Since the decompressor can
> > identity-map address zero, the parser may read unrelated memory as the
> > option value instead of faulting.
> > 
> > Skip these options as the kernel does and continue scanning for memory
> > limits.
> > 
> > Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  arch/x86/boot/compressed/kaslr.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> I believe this should go via the tip tree, it has nothing to do with
> KHO/liveupdate.

Agreed, I will drop it from this series and send it separately

-- 
Pasha


