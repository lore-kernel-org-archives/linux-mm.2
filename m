Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7EAA606A338
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bc1JWZ4e
Received: by kanga.kvack.org (Postfix)
	id D352E6B05B5; Sun, 13 Dec 2026 05:39:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE58B6B05B6; Sun, 13 Dec 2026 05:39:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFB346B05B7; Sun, 13 Dec 2026 05:39:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9BFFD6B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:39:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 37A56C0D9A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
X-FDA: 85538612250.12.1530548
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 72608140006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:39:03 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bc1JWZ4e;
	spf=pass (imf26.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797158343;
	b=tdwGOFR4Nz0ELPzVJJauB1alLvk6Jr0pgG96qrwrrqp/w7AVSWAdmbJAl/dLMLXp0C+7Ww
	uh6b3N41y0mRjXdEUvHr5rkUOp2m8A0sEOKwCfoD1ObiEfOi8l26V06zPza7Tl0Tlu62ue
	njGEF+3/5Jka41cCL+iuDEYQ4FsH1hM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797158343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wK3uHDUaqlAhaa5+Hk0K7taAjpi54aJ4wL4sciYpICE=;
	b=kteWAmIuP/JqrxGZGTBdLMVWxRb3KCyLFeL5JXWfAgQpl19XDdsYfRacPev3XZTt+eOCO5
	KwhihHXWw41cdSZmy/QoBXf4mvP9123ZmGLpJRq4gBgTKfOqqbu0xc+2tzo6ZfFmNTsCYk
	pxZGWNF8wIskXsFbVuItIksGpcpF4S4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bc1JWZ4e;
	spf=pass (imf26.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7309F43C88;
	Sun, 13 Dec 2026 10:39:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5F41F01562;
	Sun, 13 Dec 2026 10:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158342;
	bh=wK3uHDUaqlAhaa5+Hk0K7taAjpi54aJ4wL4sciYpICE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bc1JWZ4e9ps5G0B8HthhAZFUEbwhrqNoqfENciGG2MxhtbGH5KpyuExtMWGlIOvnH
	 9BqsRPcWTvmEYsTRKsOzBwk9i1XKcJ99uZp9co66aR8T7MWP5PD7qdfCd+DslU3fTC
	 g25iA4lI/qsOpDDYv914VJB0hultQlpIclK633drYlK0dupveIm8GveDnXxgYKJ3Bz
	 a5f18QeokC86IrKB99BEW+B6NsINzkv94eootzQsbkdgiLOksQu9uOi4dOAs1vbTTc
	 KVkGKFFErZZdPpDOCl4U5Jxz9vE6Lzmbf3jZRYJXsS8BRx0+fr2jf26ERM9/NxjefA
	 uuomvlzX7PmRw==
From: Mike Rapoport <rppt@kernel.org>
To: tatashin@kernel.org,
	pratyush@kernel.org,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	pasha.tatashin@soleen.com,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] kho: handle failures to reserve preserved memory
Date: Sun, 13 Dec 2026 12:38:52 +0200
Message-ID: <179715832012.737179.7211179026306709122.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 72608140006
X-Stat-Signature: z77c5d1w1ckhqjckkboibn3h5xazxmze
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797158343-883724
X-HE-Meta: U2FsdGVkX18lTJreGmD13/KoPiEGzLsbOS5y6+LlreiFFnUHW74QnyX17Y0ky6zIhV/Mu1Isn0gSwxLNxq3WH6/X/UqXt1KEOlJba01tBWjysec4w9FZ61U+ko27kxgQ3JxKpf0+G5wYHjKEor6dfuCEjlCe/wt06MqxJjIL2IIGxUHmDtkeo9d5M+6sNcC7B/QNwU+1VrBfAnoFQ+TU7EHM/pKOdfNBG6h83yps5QCQu8V/mBZR+ege4bWERV8BqWCm39Rj4pJjhJbRmGW4c85bT1Wy8Q63+6Yu6yHv+zVj7UuPGxwi32cC671vWfXynX/mSN4tsiFZ795AxOp0qP7a6bvzNvpQvrL11uD1h38LWW2I6mkiCEtdvcA3KuwlN+YAdt9I3ZQvkxnUFbNYFOTHwiwGFXUp9EmcSot7wbt1w2L6Cpcb9r2kJv+tK6+bosoxKghKBVmuhe2mOvouAakR7hG2Qj56z3EbJN6C/ZJ6wUl+PXoGgHlN5xZ9UmRMLowMopJwcbRdxSy6OklysXEpDpuGrEpNzRfMeBTCiObg3lo9E2Xe92S9o3kN7AcnQDB4e8fMdNXofATu6dhW3105EKFMgvz1vhmRRVAWBtV+YfHh9j2Nk1QZvNQGjZZGiYZFal8JZ6FpgLevbXL+9B9dXrZyQx15sYHgPixYE4ytOtuWLhSqZo5M8qaz0fuc+tMepZVfHAU2L1/odK0k7Q1GNrUfYEH0FcTRt8mofYECVt+AfZnGpNI6ufG492ZeuA2vYkVt2Io4DVAsIZSau/7ZuySOxqPaTgN0ynK4vp8M+3uOaKEVEcftwDJ0OUwvws69he9b147g1oNhx8gan/KdUO/zRcgOhX4W+t7Ue2FUulERP9z+SZ2z6efmVkO2ACykfbS32fVpCmZyd8zj81S9vyVDaJXXnckYuyROOwJ5rLZzMhxKwHXKKAoEEj9XJEW5t8Et0EXwQ4es03W
 spJ8T4U8
 AiUwpVs3/kEoE1+JeKN/X3gELgLbaS5t7NnYJ+/QjlKcCKFNByjvpZpM+zr8UwqQ1ScedzNde3qj/xWLC4LYPbHxbgYMT1KD8a4IHb5d8T5QwyNi7R9WstLqWNVpYc+uV0HQowBkm4HWH7skEfbXo13UGO2x9qhwC14gp2oevJhE8yq06wGcOt+wLuiFyHWH+oZ4l6tXFpOcVzMjD/pFP9A/Za8zvoJl9EZLKkV33fFPShjF10pJvjwle2verdoxcAcV+q6nBr3TKe7yXQjyy8hj7Z0znnYmYsWXqGfTyiYLEnrcG8GVeLlVLkHzOEuyV85mVTQ++wZ6WmqtMgJNsdma61af3J+1NBG/gG46+2NXkiNj0uxAaNUTNOPWKlULeukYJGtnKth+UiSUC5+yzQx8qUvda7KIBQGhTBTWbsIRkSO8U3m3w28wClDMt86pzrSExpuFkeO/Q5UBfCcAtYnDo9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sat, 05 Dec 2026 20:15:05 -0800, Chris Down wrote:
> When a kernel boots with a handover, kho_preserved_memory_reserve()
> reserves each range of preserved memory in memblock, but it ignores
> failures. If one happens, memory that a KHO user still expects to
> restore can be released to the page allocator. This needs memblock to
> fail to grow its reserved array, so it's unlikely. But if it does
> happen, the result is bad enough to be worth handling.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/3] kho: don't use is_kho_boot() to check for inherited bootmem
      commit: df70b5a6107d6ba18d75051867c97c4e3ddc63e9
[2/3] kho: leave inherited bootmem alone if the handover fails
      commit: 0b38e69111e40e4a5feffaaf3bbd0df9f4f6314b
[3/3] kho: drop the handover if preserved memory can't be reserved
      commit: fa7ec2829a6139c2e1fccca750c3b4ac2c400c28

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


