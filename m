Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35375606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrgkF/CX
Received: by kanga.kvack.org (Postfix)
	id 5048E6B05B0; Mon, 21 Dec 2026 10:42:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B49E6B05B1; Mon, 21 Dec 2026 10:42:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C9D36B05B2; Mon, 21 Dec 2026 10:42:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 18A826B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:42:46 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8CA111614CC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:42:45 +0000 (UTC)
X-FDA: 85568407890.08.EE3E92A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id E3E4B4001C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:42:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NrgkF/CX";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797867764;
	b=uFN5891x1CqWW8iKjvwKkH8jhUTBYywmLFDKKbNhU1758txYRRcxg2FiTjAp+sTgeK9upR
	ySFPJedDYqfU4bdZZhqHjUYgTYc7WPFt2lRqNCYdJX95H/j6XQdh9RT/j35BCenWWkeHAq
	NodIpZa8+lS119t9tU19NN2V4HY0VoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797867764;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jj1BpH/zYxqIL2IL3K7kainRYi1dboeGs9WeNNRGMRQ=;
	b=ow7MxhFpUKMBrr5GZfC4/aYDMJY4yWHVHUoW+Bc7Y9xT+Iex02+rPc1VHnQISZtHqSbKwF
	RPHXqn/UCtApg/DEAVFnRqLyl8VAypl6dQiOZwfKnLqTa/Yr4QAPSTh4/zUM0qfygadE7D
	GG06S/vQSrVcaCNWAMOK+Pm++WJ/+jw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NrgkF/CX";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2AE5460D14;
	Mon, 21 Dec 2026 15:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114C61F000D9;
	Mon, 21 Dec 2026 15:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867762;
	bh=jj1BpH/zYxqIL2IL3K7kainRYi1dboeGs9WeNNRGMRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NrgkF/CXGAGCBaqQzmDDlyuvi/EFv+e68XqGbnATbftKgycdF1+OtoCybWgl78rRr
	 olClc6JfY4d/Lkb3gXu8oyWsmfK2mlIYxZwwZYbU187mbeNc9l0BApKw6Jv9gRTqyv
	 XsjIC3HK00+7AGVD7UekAoTCguV5fvqBetX7VgMcYLHCTZshHX/T+GCoeJJKAWvTw0
	 9GC2BRJeXJAtGjBOe64Pu0LCqwsjOrcbECxvbHv4HKwJ0GHyYmIsLJ5yhtFmtbHUcQ
	 ma7vJK6hK/k+hmo7N5DVduePZc0pmzfD9+eeG0LmjtqqQZA1TEWhitYVuRz/NgIN2J
	 plEFo55vPTUdw==
Date: Mon, 21 Dec 2026 17:42:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Paul Moore <paul@paul-moore.com>, audit@vger.kernel.org,
	Kees Cook <kees@kernel.org>, Chris Mason <mason@kernel.org>,
	Willy Tarreau <w@1wt.eu>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <aylI6-6RnJRIuQbD@kernel.org>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
X-Rspamd-Queue-Id: E3E4B4001C
X-Stat-Signature: s1ghw5p8rai1cqysfdp9fzuizqeft66f
X-Rspam-User:
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797867763-312422
X-HE-Meta: U2FsdGVkX19jx7L/41oAeLhLyq99/R0db1PwBDIdpg0gXlzER1hiUIPTPSmHI7/2rIZ5YLDpJkBLC58wC1VcEwliWMC2gXakjsRDGZ+shG2v/VKb329bY2dQ7i9nadd7xO05Vgx8Ue9/gPMiN6tl0JTjQPHMfUZ6bsssoxOAxs7jRR/9KIYmSMm7h6ao6/HcoeYVciL3kzroXBMGAexaqYkRswu4/kQ4hxgRa1o7m1raebkKqF9YQkTakCLesyEGWKdrUE+nW4ev3+Jl82ikvGSGybLKdQ+1o0sFtkxkjvav4gYszDIuyoA9YwXdJw8d0Ru/FDe09ftdr44GcyDfUNDz9F90ZEynOvg951YV7KH5tdnn/15X8WVowSYQtl2nhQkvMgHTvaohCLCUvAAmnQxYfaHmLwS/eCcdJR/5iEnqniYnHOXH0OoCx9P6l0Rnt8FRLuMT2fIkhJWcgW+eikQNilXntg963VIvtSRLbfotQ8sf1QHYWoJBKtDMPRuLTJt4gTm/z1X4bfmoEhNSFUlDFkW5VM5t5bsaR8pED9r+ZWIFiyJkNn8a7wUVxOhNCh4c1IPcqtX+M3gPD/F7jRYJz++yxOdGfhv6Ka3Cr70mZhMr9XCQh9FNLji0hsycXG5h2z2p99D/Sq6dDMVjZWd2M0BLsn0m8JFV3mp45ABgAO8qy/ejVjm01MnjSBVOAGCX6X271ZAKDvwsjwkpvaYIw2M//uJvisWWt3QOHDMvjJ2/eoGPGnUyMEEPyCBlK0SJ6SgXeNmFxcokDgtjbcHrxh8u5CX/DoQVam6frfaR42M8WsKDFWWJXZde+HWuCXMBfT6qe6m+Wc2KHb1vsy83ykmH9V33AoZnM+2FhnOmSYXnkNLytAOJU6m0GpxVCeZ5ChkXmkRaYGQalEBpR+MALSWdWa/GrOYOVkgvTIbMot2qRut20b02y7LSnnUVkNVLsS/ppb6VFsNIrKY
 sVV8UKJ8
 ZRhPBLV8rMg++0AeJw6FGDzQGvPWNREm3MoPL802Q6GqG3L73SjAN0VjovpdVoZEn4s1zKmlj8GXvUdJgpDWGx2kHkclgCaH1720LNoBZf4Vk6ECm9Y+1K/VvnebhiI1UJ8hH5d4v3UZPA5Xz79v4U2MGmfjZmhvduSM56yxkt2MLT29FpgTpeSaSDZ20oGJ0hTnof25CaKlyw1RXn6qeNjsRhO5hResdF+ki+2IWfmxJDpItrKWG1qeimHXqgtDlHu9unKwh5G9apMk24VN9y0XxSUAeHQr7Vh/bKOATKWGnyeXbW2g0odQ1q5Q5ocg4SwNR6qZtlXtyVyZtYseuchi0L2pCaSkdwJ1finZsXuECzteyaV3frz5k/keWVnfIoNEr7mchITwLnPu03Q7JoL6VFjam1MnjhdZY+LfI70667eLstQ2zOJtvvlvtQxflV3iNvx5vvjit0pUXPNfiLoKNlV7vjOJfcrltEaqiAHRHgV/iEFIH9bXPxBgByNUVY92VVcZTRtGJr171HMRYOup+oxlTL49yBojYxgyxALxESSQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 09:26:08AM -0800, Chris Down wrote:
> get_cmdline() and /proc/pid/cmdline each have their own code with its
> own nuances, despite largely doing the same job.
> 
> Unfortunately this has caused some divergences over the years. For
> example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
> in 2018, but get_cmdline() didn't catch up to that until recently. The
> two have also come to disagree about tasks that overwrite their
> arguments, as setproctitle() does.
> 
> In terms of archaeology, commit 21a6457a79a0 ("proc: Update get
> proc_pid_cmdline() to use mm.h helpers") made /proc call get_cmdline(),
> but get_cmdline() can only fill one buffer from the start of the
> arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE limit of
> /proc/$PID/cmdline") gave /proc a reader of its own.
> 
> Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
> iov_iter instead of a user buffer. /proc/pid/cmdline itself doesn't
> change.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
> v2 at https://lore.kernel.org/r/4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name
> 
> v3:
> 
> - Send independently since the other two were merged
> - More comprehensively list the changes (David)
> 
> This is based on mm/core's for-next, since it needs "mm/util: don't let
> get_cmdline() stall on file-backed arguments" and "mm/util: drop
> FOLL_FORCE from get_cmdline()" from core-7.5.misc, which mainline doesn't
> have yet.
> 
>  fs/proc/base.c     | 133 ++--------------------------------
>  include/linux/mm.h |   3 +
>  mm/util.c          | 173 ++++++++++++++++++++++++++++++++++++---------
>  3 files changed, 145 insertions(+), 164 deletions(-)

-- 
Sincerely yours,
Mike.

