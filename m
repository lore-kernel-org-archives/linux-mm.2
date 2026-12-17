Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 236CE606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h78QMlSy
Received: by kanga.kvack.org (Postfix)
	id 288146B05D7; Thu, 17 Dec 2026 13:09:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2391E6B05D9; Thu, 17 Dec 2026 13:09:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1509F6B05DA; Thu, 17 Dec 2026 13:09:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD6F26B05D7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:09:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 57C6B8040A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:09:08 +0000 (UTC)
X-FDA: 85554261576.05.6463603
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 9C2E240013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:09:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h78QMlSy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797530946;
	b=LzZQZelVLzrX26uhFUj/s1Z1d23K8VKNGAXbJ/lVPD0HM3Jxj3C6NSzjOsAIUz6iAESbqP
	skRBhztm00BulD1Fq8jsRGOpEOYJMwxLCwcvxn20MI52flGwF9nQ414hbEPPp7yCSGouhz
	ART946jbIuneQohRAkxW26Uswe1z/1A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797530946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/mR0blHC8ld6ySdkwcx2sKaZ8drEoqLMrMSKhlhAtqg=;
	b=FYlEiLgcpUN13JEFXTuF/2Zj8P7s0WL9e3La3DfEKL4OVnAEZ0X/4ivxkbQPs/3faoSb2+
	MsfQa2e9iBlowwCJPbbbpGqMOpCZbSyB1WxQi8VkldOfrTUsYKJt7UAaQ4iJwyoJVYnBsc
	67eSipwt//3VpLm6nD+RLzWyqlnb+A4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h78QMlSy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29DC261C72;
	Thu, 17 Dec 2026 18:09:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFA21F000D9;
	Thu, 17 Dec 2026 18:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530945;
	bh=/mR0blHC8ld6ySdkwcx2sKaZ8drEoqLMrMSKhlhAtqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h78QMlSyH2F8jEiBYMrtxOvtZQdbKfje3mH2L3jiffEGIGLSLYyi9l/8vQpDBEFxT
	 OYtVDhFuhpWplgwZbGZm8XdfdVtpqyCIoBdxAQQd4ZthUgeME01j1uuKMDZ1XmMAzI
	 4klRblXEQ4h+rCdHOvO/oXW6IDP9Lqusf9+IRJfj/p/2NQg0hHv3JhnB5Kzuup0xID
	 jhXHqhdL8oPmDLGqQwYBqJNzSZoX0ZQt10Egyhq5yNdn8tbdaObolmziegO83u1llj
	 1R36yz3WQJoXr7K5LngIIRd2NY8fVqjxWJdi0Z3JAw4PthxN3wjD4Q8r0FRavMjVDI
	 OHNpOFfZe7fDA==
Date: Thu, 17 Dec 2026 19:08:53 +0100
From: Christian Brauner <brauner@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, ljs@kernel.org, linux-mm@kvack.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com, 
	jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev, oleg@redhat.com, 
	kees@kernel.org, peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org, 
	tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <20261217-tannenwald-medium-elegant-b8894a080777@brauner>
References: <20261209214808.21440-1-mason@kernel.org>
 <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
 <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
 <7b2c23cb-12d3-45ee-8235-81bde37dcdbf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7b2c23cb-12d3-45ee-8235-81bde37dcdbf@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9C2E240013
X-Stat-Signature: 6qtbinntet3k9y6w7ni67ukryo48w3fp
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797530946-431010
X-HE-Meta: U2FsdGVkX18kTIYLMWZ+r1JcTqb8nS9OZIieLaFnMjWe9hcc6oyRfio0lxdj55vLgRyYSvByHciuSYZ78XLheVwPIDKWiZ17Mpzozwy50mcdXQyVdXsL4qNeNxa88MjEJhHmFBv9gbcN/mw81YTIJZHAfYyHl8eehXWSfK9Ozm68kC75XdMSJL/C36OUKqCS1yxgW+JRkwM6lgz/xGSTCg+LcNRy0iV5njNlh8woWvcRwCO6cxL9f7r/YEc+YRf5iou+9XTRTK5m1pgV15Fo+R8SrhaLXxFpQBXMM1E/JCkBhh/mgMQksG+fkPHKRmRZWgqy96bx2zEdnoTzoMG/rQCmwvse9oCaPLUKeegzSedRkP+ePDsaJam8/Tc8q6BwW5hM24oa8rRMySZxdKGcNYUJV0COSwr1mbeFObb2lumPSAlMA5E22FmQSqppcqgyUI7TbbBRuzs7Sg4BFICK23Xcr6A9rawGCziLYFFni98YCpjlw37u3QykpUbr3aG0MkufPIaNfKkoPBhhinqxSZLjuKW9QhUIYg1nqBrWW60L6txbwnDBfLo3A5TEI5TQjHeiqNxJ1N3iaZhhKzf5IbZXN5PfKxbzGeHjWHt82Ng7qXcRNPzALcLA9uWYY9Q7WId0uXFmgPLI4dKvye97AS3o0jOoq0WgHWD9p9jIQz/n7LJ2yjSuJirsSetJowPhpcL51zKc3aPJoPIW5QKG+oMB47ZkBEwjVRliAwzRiS7JXIA08JeKwxnyFuX8kJhVFxxqjkCCy2g9nbD0r3/RHoVjnqHjy1pPBErgtCJJtdnsBGZo96qmXRtSBPUC/1ZQk8kXJijAPqWWypOIkd6nOiU47xR8s3X1ZW2DnX50ECbEDPxEEV6Yvv1y/xFy8XGAyGp81vmNIqaMTA6KtJw9GEJSu5bwsp0SSyWG4wG7AUn0h09wVsULHzxjb5GmfBD33vfPa3IzDlHMA/ZEn0I
 dWmuGxp4
 3cKdYmwzxrdg7tbsKSt8Z4QXoZYYW+D9DPCCAQ4jzodWOiPlKj+fCRDeIg3u1KguxsIZvbTeNxRG8dLKTSU844AdT2dbu8/pDcIKBeC+Me8Z4VpzSbeqOcSPoisX7z2Zmt7E5otkmM3J0zdfDSCC+66jkGmqYz+RaRUOxQ14LDCHcOOunCZFhV/HtDDRnvEu5K5Qz7W3UBtGatSWxt6U/nPazQlM8BCRSj8J9YlwoXck6QD0MOVFrp6UBIpahijYywhc6oin3bM5LEScdetJeUAd6DtxRNAvpqYdXB6+W+FfEYHWzlEpuezPenHqHzyedBLAilzbGJzVEzTvLV8sd0KbaRY0BSrarIu9qYVuKgv/MfRLzZ3FD8xuistQpbzdA8Jpps04lyKQvjHLTE1Ago9qUBHblBMIx+GEv8IcEAI7bZ9ypFKapK1ZtgeL9CQxWCMibxMKg5SGcn8M48Ex48R5IEMhy6Oz4eQjOYMxO0p/n4Qx/d6MH9TqDq0psW+4l1v9ZD8NiXq2jadc49N11OfKsHFFYqFX4h1BtZVPIqAfEceFWq3y3FkYhoE6DD8vrZPyDFPSalsDmrXGCQLRRjXVyKW0zQaYTxePe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > and if someone is permitted to open that
> > many files then they can blow up 32-bit counters in vfs (dget(),
> > mnt_get()).
> 
> The dentry's are per file and multiple ones can target the same MM. But yeah,
> maybe they need similar care? @Christian?

For dentries we have know about this for a very long time and it was
never as straightforward as just widening the count because the spinlock
and the int share one cmpxchg'd u64 and struct dentry is exactly 192 B.

And you will all notice very very quickly if we just widen that. The
problem is that our unbounded source used to be trivial due to negative
dentries. I have patches from Neil in vfs-7.5.lookup which changes the
rules so the number of children no longer touches the parent's count at
all - something we've done for mounts years ago.

Other sources are references per struct file and references due to mount
copies. Mount copies cost twice as struct file in terms of memory.
Practically it's limited by RLIMIT_NOFILE, file-max, and nr-open. Even
with that completely lifted you'd be looking at 1 TB of files to wrap
it twice that for mounts. So I'm assuming worst case: every unprivileged
user has no limits whatsoever.

TL;DR for dentries it's not a convenient "just widen" it but the problem
is a little less pronounced and we're fixing the one direct source.

Then:

(1) mnt->mnt_count (per-cpu, 32-bit sum)
   Cheapest unprivileged avenue: files open on a mount you own in a
   userns ~1 TiB and only if all limits are completely lifted

(2) pipe->files (unsigned int)
    Cheapest unprivileged way, cost: FIFO opens ~1 TiB and only if all
    limits are completely lifted 

(3) inode->i_count (atomic_t)
    Cheapest unprivileged way, cost: tmpfs hard links in a userns tmpfs
    ~1 TiB the shared anon inode ~2 TiB

(4) sb->s_active
    Cheapest unprivileged way cost: 2–15 TiB

(5) inode->i_readcount
    Cheapest unprivileged way, cost: 2^31+1 read-only opens with similar
    costs as above.

(6) struct file, cred, pid, namespaces, ucounts, fs_struct, files_struct
    unaffected

Easy fixes - even though it's unlikely to be a problem - for the
non-dentry case: s_active, i_count, pipe->files and the mount counts can
just widen without incurring cost (at least on 64-bit).

Now please all go away for Christmas Holidays and leave the LLM
spectacle alone for a couple of weeks.

