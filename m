Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C3C5606A32C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIYJ365x
Received: by kanga.kvack.org (Postfix)
	id 123AA6B00EF; Wed, 16 Dec 2026 11:07:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FBC66B05B1; Wed, 16 Dec 2026 11:07:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F05476B05B2; Wed, 16 Dec 2026 11:07:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5A4BD6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:07:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3405CA809C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:07:47 +0000 (UTC)
X-FDA: 85550326974.28.C1F51E5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id B72BC4001B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:07:40 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hIYJ365x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437261;
	b=QiatfPdHJcO/J0UOFwgHfLQeApCH2VqtQpRL2x/YUQqkoeOBF+LxL5pbqzW0hEw1p9meZ8
	gudLsaE4Blr6JP/Y6S7JLupgtnxeIB4fTVd/aF4q2ncBDYOU6AuDeBQNL/zdjE5SWIsKwj
	wyic2bL6V9HGGFciSsAt0D3Nvx0rUVM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l773Lt3g8Cu8r/c530M5J2f7psNHqPRZwmaHPXeGDGE=;
	b=EhGNNAso3OlzCwBMwrdUYxR2He84VLZinAb2gHUEOBy/VzZcxjTTnpa1ejyXZgKOVFbB6b
	OgbAb4i2Jctcpz7cl7z7fFtTIIDrJMlReqDVwQItPb9w8OvpeNCCo3sWFVmNLofxs/o7mI
	g1aYk4gabtgbR7nvnBnGl8AIfX0+Zmo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hIYJ365x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07EE440123;
	Wed, 16 Dec 2026 16:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D391C1F01569;
	Wed, 16 Dec 2026 16:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437258;
	bh=l773Lt3g8Cu8r/c530M5J2f7psNHqPRZwmaHPXeGDGE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hIYJ365xRgK/0RJXvBjrE1K9MIFMf9Zjq6Edd24hgCMXZMXnETf5eBJjhAq3y5Jum
	 N+krjxh2psr/v8hu75GSZu/SydAZOxOYys4Ld9jFwtbKQs3UGmvdPKXHLidIl1l9Mp
	 +xRInew15S+01+1AWdDY7mo8X8I7ojbtUmqVLdZqZ2L2/GbWZKXYa0ylk4vRvybE69
	 vtQC/fE9C0evo8QielKlL8VHa6ecir5ZvTGWCIOx8OleERfD86dKjSfh8TxZjG5AEZ
	 /6dSQ4U+lqLfO0FXQTLejm5Q9JS4+pd9L8gN52xEWY+bH+cbFlBHuQs1N5DB75SlHU
	 5BDfrIzDDYaeg==
Date: Wed, 16 Dec 2026 17:07:32 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="6ao2idmidj3vzgzl"
Content-Disposition: inline
In-Reply-To: <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
X-Stat-Signature: wnje7dukixrnkfzx6exzxkk9pfppzhrz
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B72BC4001B
X-HE-Tag: 1797437260-22769
X-HE-Meta: U2FsdGVkX18OzP87OsuR47GbQw42m4eRiPZlTXa3D3UIXBWelWqjN4zkRh/Yy/MvXmvjZuH4p4SdPPXNtE7y8Iw7BHlfk5k4+9HbUnlnak0M4qtK9cZIQN4mFKnZrpOGcwyUULPvmZX6giOz86r/XJQLi67rgof0u7TwFGy+NyMXAJOT/jSsZxDuTWvIYkdYyzM1avsQO1ClOy9p6wRp8PTNIQ3M/v8wrWkvr6stYS4MVOgDoHl2bMqr0ObZEaXatGUpj79w87edmuHZlsthDkk4JsGnmPvprypgEk1N3TpCylRq6YbVWUqVcV9r0rrV92NNuPmXnA50krUtrOzj/vf324sc2ZrVU1EleXghTcVfgKJrzOQDxhBjaX3Yg2LV743F3ulzPL0FFW38QkhwYyJ7dFMbEh54B8YYDK+JXfO1/PPTJGAQ2/5ipGemzftsqSnTgPVar0/CiDGjZrYKHxhhd+I5LnYBSBrMFW9fiNcAYLI7FldjZKHx0KefjnCQ6j5PhCvXaPUQeu9o4dwszmhHF2Y+7OEeD4waoWLWkWXhZvlSEcXFwJGBLA+sh3a75M4aY9NosLh1SXJYh3zmaqbvHHoqU4/adfqNljxXx/b1nv34/BxVtLD1i9BPDq13hd8YX53SE6ho5WiBSdTsFfmxbGQHDgnNS2w+7lkgaPPMOB46od4RTzZjH58KYslYHKDj1/gB5BeKknkXtfrEaQ1XUYBvNgwtmI8ZvIDGrbjFOirB0QK3qndpnjNrCxXHjrBmK/817dEvBvtycx510OEiJ166HZPJ8X+msv5RCkq7YWYSiNBRWVyLjvcW5Hj5voGw1uD5UJTwr7S/1zDJUv6YpRWiNdmKJxjMXHZuMq072BmcbqgqBKBCcglUKG3CJWC6uId2ms5lI4uAn+hQDZ9ZZQ3BVSrlVxc+5SULh3G4uyjjuBUoNQz02GzWQsjEdCoum9mhD3kkS2qp0qh
 KzPVbLhd
 58i1e3kIgM3iNyPmC6YrA25dWJcKDpC6aZBo1G3iN6voDTJAp8K9Tt8JnBAfFvfCja3QFr5sDFgynmaEFdLOnBwJvMtechcnA9zM0ltyhAGgCa4NBnDzp3Fo+AH+fggHurFyVedMn3WCZTgt0+GerBUAqwXRpRhUJ9aDG6AQQsJ7ZMXVa9iBXlWBNX9RGZs0Shg55Lsdk9h/Knj2gOO6slkTGiZtX1SeGh2i8rnsFOA1HryZnQSx40zEryOaEhyxKQUPLJ1GWUgKnn2YeNaHqDFP40G/q8QkscXU+OuWNg2q/6yo06G8xxARcoLxA9didD7N93jsmT8Haq6NsE+vnm8oxNq5dMekEGhEYvilJExWhEpCh1GL6eu96gLiEQ+rzhl8DBqb6knB2q/EXpZWZscIL0iyACSsrtAnsz5PMckxCqfZ1sOIY2/Zg8yX6tsRh8Q7f6V46KdHuxU1rH6QGSM7vfZlU+ubIiKtxouD012c2rJMACmCDwzmW6gDDDEEJw/H7jAMWbxnf+HufNNOyPNhOsxFBtedwSpjv1wAeFtw4A+XJnHCcf+LAQwTJ7fFlGiZSz9aRaNHqoiC/LNt7sI+3Xe/3nSxVIFest47/vUiU+O69qMOy/gL0aZsnbPwpmcG8m1pI/XdGbmNN2HRVz7LIAT/ufJpsX2IHqdryDschh0+OrGELfYI19QSgECfZ63yLZXC4fFBBLt9Fk5Ws9dXlJkmcy6FkzUumDQVegDqa63V6Ny+yfZzUv+PAMlKGIxCalzuS8k20FkWbcmvM8L1lMmUKdk4UNuqyXgXKmW+t1HGipUMJ+kONkWWCJjbcEw6HAOtGBf2ARbl6wlQUDK5rn8NNX+6he71CFSyfxCPNTwT3FtKTgZVXtVWz+D8HkOzJ3N8tdArvnrss1xRpK5RD5EDTv6qheHmjEyKg7YdLMi+BvoHO+XT7e0cQW7CGTyRPcxqU+dtfMBEwicX/4PL7pLom
 CFcPafvp
 ix65r/U2tp6yPapRmNOGJBiQx34a3nTNdsfcqgivni3PU2RNcfKLI3f4fQdlAkr2VFFMdJNSIztM3pPbLNO9Y0bxFShheD3TYi8VNGCe/VoIj3N80wkbt9+3YDKOgXLH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--6ao2idmidj3vzgzl
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

On Tue, Dec 15, 2026 at 12:39:47AM +0100, Christian Brauner wrote:
> On Mon, Dec 14, 2026 at 03:36:00PM -0800, Linus Torvalds wrote:
> > On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
> > >
> > > On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > > > Look what it also points out based on reading your notes:
> > > >
> > > >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > > > readlink_copy() while holding the target's exec_update_lock. name[] is
> > > > already a stack buffer, so the fix is to move one line after
> > > > up_read(). Christian's planned lockdep marking of this lock would
> > >
> > > I already fixed that.
> > 
> > Yeah, the point was not that it was a bug - the point was that the
> > tool ended up able to flag it.
> 
> Right, nice.

Fwiw, I've PoCed another approach that allows us to catch this at
compile time using clang 23's context analysis. It's quite obviously
limited to one compiler right now and a rather new one at that but it
does catch it during compilation which I find quite appealing. I guess
we could also do this via the script though.

--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename*0=0000-namespace-catch-page-faults-under-namespace_sem-at-compi;
	filename*1="le-time.eml"

From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 00/10] namespace: catch page faults under namespace_sem at
 compile time
Date: Wed, 16 Dec 2026 17:04:56 +0100
Message-Id: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/13MQQ7CIBCF4as0sxZSWBD1KsaYgU4t2oBhaK1pe
 ndBXbn8X16+FZiSJ4Zjs0Ki2bOPoYTaNeAGDFcSvisNutVGaWXEM6a7CLHHaczCxZBpyRcMOL7
 Yszh0rd6jsgadg2I8EvV++fin87d5sjdyuaL1YZFJ2ITBDXWqvPzx8p+X9Qzb9gaq9uTltgAAA
 A==
X-Change-ID: 20261216-work-nofault-context_analysis-9d028a1b6acc
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3834; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RvGhf6og+i8f1rKX0fo98Yl1FUZkn0mfeQlHkBVp8bw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIraoq9v2pMID8UhN2aRtrHL3NfXV5PcA/G6Xh
 emPprBkxoSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2qAAKCRCOsFbVPuyx
 Lf9PD/9ELTQ6y7VFomHeWJ40SnBCCSYc/ZHqpK2mtVeDfs4QcIXjezNdFirMoDw4Nfp2fPt60rm
 UW1WNT1WnRXPmjvgk6qKfSJQtc0C6nzIwIs3f/tcDq5ZHj8FsVy+euDlxsiS+C5midxbG3+a/Tp
 nJxhkuMhC/sfp2chZj/2YnbH0ybNSChV9gEKYAwLhP0DomNlyN3aaJtwmOGF8MMWDyIOPwfJIse
 lvh8JFi94LQWfDe8NrYT13oUBK+BXDrPu9ErUseWMM0lDOTkfFOmsQEfnT4QwJFdH5enuuRRqoq
 dPiSqF7+MYjaARvYo4HDuhfmxCLAAA2gokYQq3yGC9Xmz1YLlV/V5xLZuX1jGC5upKBjQCiqPMn
 /Q2NSBv7w+uDvXnov+NbVQnL8PuTAQ4W3SxIGDWQtANDR8KTKOGbf+HMLSz4V3gtIYsYCVnUJpT
 7AV+MeDq01maDP7QqTO/f2NvP6nzUkqp+xmtFu0TywnQSD1QH2zdKb8b6ElAnSMOi2BMV4v6zeq
 RK8yXpRlpYxiV1v8hUW02DxsMq9dl4bsxA9ntzRnfty6JGa5dWPKSdX39LolceU4IikDIDC+Apd
 38dFa/LAk8/AvFElRLJCdUjcW1M4KGeAYLf9pPQH0PTtV8NuJxpHvkQVxURnsq4FQpqxe89fw6C
 OC6gZln3ohGloEA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Every mount and unmount, statmount() and listmount() and every read of
/proc/<pid>/mount* takes namespace_sem. If we fault while holding it,
e.g., because we copy to user memory backed by FUSE or registered with
userfaultfd, all of that stalls for as long as userspace wants. We've
fixed that before and we don't want it to come back.

The compiler context analysis is in the tree now so let's use it. This
adds a NOFAULT context. Everyone that holds namespace_sem is in it and
everything that may fault requires that it isn't held: might_fault(),
copy_{from,to}_user() and friends, user_access_begin(), GUP, the
sleeping mmap_lock functions and guards, fault_in_*() and memdup_user()
and friends. IOW, the compiler now tells us when we fault under
namespace_sem:

  fs/namespace.c:6452:18: warning: cannot call function 'copy_to_user' while __ctx_lock_NOFAULT 'NOFAULT' is held [-Wthread-safety-analysis]

With CONFIG_WERROR that's a build failure. And it happens in every build
with clang >= 23 as CONFIG_WARN_CONTEXT_ANALYSIS defaults to y there.

namespace.c gives 19 warnings of its own once it is opted in. Patches 1
to 5 fix them and patch 6 opts it in. do_lock_mount() and friends only
take namespace_sem if nothing failed. That can't be expressed. So mark
them as context unsafe and tell the analysis that they always take it.

What it doesn't catch: the analysis looks at each function by itself. So
a helper that faults further down and isn't marked is invisible to it.
Same for calls through function pointers and for fault paths that aren't
marked yet such as strncpy_from_user() and iov_iter. And gcc and older
clang don't check anything at all. That still needs runtime checking.

I tried adding faults under namespace_sem one at a time: copy_to_user(),
put_user() (also in a helper that only asserts namespace_sem),
user_access_begin(), masked_user_access_begin(), mmap_read_lock(), the
mmap_lock guards, get_user_pages_fast() and memdup_user() all warn. A
static helper that does put_user() doesn't.

namespace.c builds without warnings at every commit with clang 23. The
mount_setattr, move_mount_set_group, statmount and listmount selftests
pass on a kernel with lockdep and KASAN.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (10):
      namespace: split out mount_setattr_apply() from do_mount_setattr()
      namespace: annotate lock_mount_hash() and unlock_mount_hash()
      namespace: annotate the mount_lock read section in legitimize_mnt()
      namespace: annotate s_umount in vfs_get_tree() and mount_subtree()
      namespace: annotate namespace_sem
      namespace: enable context analysis
      mm: add a NOFAULT context
      uaccess: annotate user access for NOFAULT
      mm: annotate GUP, mmap_lock and fault_in_*() for NOFAULT
      namespace: don't allow page faults under namespace_sem

 arch/arm64/include/asm/uaccess.h   |   2 +
 arch/powerpc/include/asm/uaccess.h |   3 +
 arch/riscv/include/asm/uaccess.h   |   2 +
 arch/x86/include/asm/uaccess.h     |   2 +
 arch/x86/include/asm/uaccess_64.h  |   1 +
 fs/Makefile                        |   1 +
 fs/namespace.c                     | 153 ++++++++++++++++++++++++-------------
 include/linux/fs_context.h         |   3 +-
 include/linux/kernel.h             |   5 +-
 include/linux/mm.h                 |  24 ++++--
 include/linux/mmap_lock.h          |  15 ++++
 include/linux/nofault.h            |  20 +++++
 include/linux/pagemap.h            |  13 +++-
 include/linux/string.h             |  11 ++-
 include/linux/uaccess.h            |   9 ++-
 15 files changed, 193 insertions(+), 71 deletions(-)
---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261216-work-nofault-context_analysis-9d028a1b6acc


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename*0=0001-namespace-split-out-mount_setattr_apply-from-do_mount_se;
	filename*1="tattr.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:04:57 +0100
Subject: [PATCH 01/10] namespace: split out mount_setattr_apply() from
 do_mount_setattr()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-1-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3234; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SMWjG5mEg0XAXyztmZsVAWK9bN3qBvTWgGRiF1Pcjuw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIraqZqnugiLbJmtPwHXyZ9bBXIp11wW9z4bDt
 6cBkySRCViJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2qgAKCRCOsFbVPuyx
 LQmBD/wKSVafNfcbs7d8Set5ePBeE49im/xDnOXQqj8JEA5/U1BIxxbqQqU6Zbgx+oFUuOwt2gX
 XF28Oo3fghYWwh8shLZQ3lIsXsXBhc51DPWt9lbI53aT6fnuQ6CfuAm9gxBS8M2Fg0LmWC26jLm
 BtL6w2cmxBfI4Xq496w3v9vN/ZqAO/pUDhT5e52xAENH22GJYhvW4RH+lP7YYE+G4RCVD6NR9LP
 y/YLaf/8VolEpxGeWuRUrVqtLCGg6jhs6glkVValgDPKt7PGxXONyFam2VooZu1gyOEhVepEj+1
 J6dVD8M9R6tPAOh5Zhg9MdW/juq5HgIVt+qoYjUbaLE98F5vbtU0a5H992QUxnfp6WsVetQNGGy
 qAl4Fctpo9LZ+SCj03G3LtgURvYSdUieWjoaQQigA3vQk9eR2jMRfIkDnZE+mfvRCcWVk6Npx7k
 OjLBcCiim+fM1Jh9b5G87GgeINKhx25JTyozoNlwAPtozBDocXAMocrBFUnLwqne6Z8CMBgitPv
 iqHQ59mDYqb/lPbcZY3eN7hYo2IGwF92ko3jsXPoauY+64PTnCUCutwlXBmxkBXvrHRd09RYHlH
 C0l0wLtwzhgG3ezE4IldAbiO4y7qn6NB5a79tJtVVN4smjHu2gOLlpk+2YN8qMe2rW/a619ilBw
 D2K6JBy+e7/wbcg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

do_mount_setattr() only takes namespace_sem if the propagation changes
and drops it at the end under the same condition. Split out the part
that runs in both cases into mount_setattr_apply() and use a guard for
namespace_sem. That's easier to follow and the context analysis can
actually check it.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 76 ++++++++++++++++++++++++++++------------------------------
 1 file changed, 37 insertions(+), 39 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d610..cc31cd6bf6cb 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5144,44 +5144,10 @@ static void mount_setattr_commit(struct mount_kattr *kattr, struct mount *mnt)
 	touch_mnt_namespace(mnt->mnt_ns);
 }
 
-static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
+static int mount_setattr_apply(struct mount_kattr *kattr, struct mount *mnt)
 {
-	struct mount *mnt = real_mount(path->mnt);
-	int err = 0;
-
-	if (!path_mounted(path))
-		return -EINVAL;
-
-	if (kattr->mnt_userns) {
-		const struct mnt_idmap *mnt_idmap;
-
-		mnt_idmap = alloc_mnt_idmap(kattr->mnt_userns);
-		if (IS_ERR(mnt_idmap))
-			return PTR_ERR(mnt_idmap);
-		kattr->mnt_idmap = mnt_idmap;
-	}
-
-	if (kattr->propagation) {
-		/*
-		 * Only take namespace_lock() if we're actually changing
-		 * propagation.
-		 */
-		namespace_lock();
-		/* invent_group_ids() walks the tree, only walk a mounted one */
-		if (!anon_ns_root(mnt) && !check_mnt(mnt)) {
-			namespace_unlock();
-			return -EINVAL;
-		}
-		if (kattr->propagation == MS_SHARED) {
-			err = invent_group_ids(mnt, kattr->kflags & MOUNT_KATTR_RECURSE);
-			if (err) {
-				namespace_unlock();
-				return err;
-			}
-		}
-	}
+	int err = -EINVAL;
 
-	err = -EINVAL;
 	lock_mount_hash();
 
 	/* Checked under namespace_sem already if the propagation changes. */
@@ -5199,13 +5165,45 @@ static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 
 out:
 	unlock_mount_hash();
+	return err;
+}
+
+static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
+{
+	struct mount *mnt = real_mount(path->mnt);
+	int err;
+
+	if (!path_mounted(path))
+		return -EINVAL;
 
-	if (kattr->propagation) {
+	if (kattr->mnt_userns) {
+		const struct mnt_idmap *mnt_idmap;
+
+		mnt_idmap = alloc_mnt_idmap(kattr->mnt_userns);
+		if (IS_ERR(mnt_idmap))
+			return PTR_ERR(mnt_idmap);
+		kattr->mnt_idmap = mnt_idmap;
+	}
+
+	/* Only take namespace_lock() if we're actually changing propagation. */
+	if (!kattr->propagation)
+		return mount_setattr_apply(kattr, mnt);
+
+	guard(namespace_excl)();
+
+	/* invent_group_ids() walks the tree, only walk a mounted one */
+	if (!anon_ns_root(mnt) && !check_mnt(mnt))
+		return -EINVAL;
+
+	if (kattr->propagation == MS_SHARED) {
+		err = invent_group_ids(mnt, kattr->kflags & MOUNT_KATTR_RECURSE);
 		if (err)
-			cleanup_group_ids(mnt, NULL);
-		namespace_unlock();
+			return err;
 	}
 
+	err = mount_setattr_apply(kattr, mnt);
+	if (err)
+		cleanup_group_ids(mnt, NULL);
 	return err;
 }
 

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0002-namespace-annotate-lock_mount_hash-and-unlock_mount_hash.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:04:58 +0100
Subject: [PATCH 02/10] namespace: annotate lock_mount_hash() and
 unlock_mount_hash()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-2-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=655; i=brauner@kernel.org;
 h=from:subject:message-id; bh=v2l7luQFBveVFfZh2edViey/nJ/qlp4Wu1FDe7VQgs4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIrasdiqOZKDpSaWBPcu57lE21JHRaZHaJ9xd5
 pw15YrxhB6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2rAAKCRCOsFbVPuyx
 LYFLD/9Q8x4y9tTGu3QltFRKRRscEUsLxUqMDuAZDzCba9paIafYAybFvKKEgtb1FktSH9y7363
 hHGvQJ1aeLO6yQlryspWVhjhqpQxN1lGfrT6Szxkr9xWb/NYQcG1OFNstD7fdqh/T7YON8HhrRX
 jt/WEBAdrxyYqKFcApmHEdouohDF5iVSvL3+tewPjH8ck1PVRghuaooyCioN4WunZUucn/E+yO+
 93jipaDxMgcG7ao9w7Q4R1uMI7IHO03hIuEnSvCNuSiXY2F79/djL7370Rk8bakS4PokviHtjSJ
 +CDcNLn5Twi1z1UkIoLbJ1Qcm8ium2cwgsN2UuFxsJcredDOrRif+EnKOLk8+FABLmjlrFY1rid
 XdhgEoMIK7Bl+4WK7E5NexLqN/Cq8b1GEZPslQoCIa+RQsqindW4N5CK/iTdinYtxDGdXRYQfHJ
 5yqwjVdWpodxwMa5Zjo5cS7ByUBITlRSa8C+uP62SBDh8BD07mKyMjGpqk4/tl14yW8PNwGnFoE
 ySk8f36CToTp8dBb+Uo4Z4+ArMUZhdviH0j7IIfOtN/0vdFejGkFdl6KBqLwkxABgvd8pIvbI9T
 z/7UKWeQyE7M3BYQIkXjxH30XLB90Tky9hc0Ptmrlsc4WlVEeRcaEqZBPI5qKH7ICs04WDs5bjI
 OT3mUrdp4pG5CpA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Tell the context analysis that they take and drop mount_lock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index cc31cd6bf6cb..93cb2131f499 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -187,11 +187,13 @@ static struct mnt_namespace *lookup_mnt_ns(u64 mnt_ns_id)
 }
 
 static inline void lock_mount_hash(void)
+	__acquires(&mount_lock)
 {
 	write_seqlock(&mount_lock);
 }
 
 static inline void unlock_mount_hash(void)
+	__releases(&mount_lock)
 {
 	write_sequnlock(&mount_lock);
 }

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename*0=0003-namespace-annotate-the-mount_lock-read-section-in-legiti;
	filename*1="mize_mnt.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:04:59 +0100
Subject: [PATCH 03/10] namespace: annotate the mount_lock read section in
 legitimize_mnt()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-3-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2118; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zsNQ4wUQhpdj98jIDpYJkr6go6QoUgzr/jwocTy4PTM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIrauY0M7bN4/MkOjPMQ4fvPL2UGBf4UpDzjZO
 y2waz6arUWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2rgAKCRCOsFbVPuyx
 LXUAD/9riDRlg/maNptvsTF2l+356QaFncRS5h1Gbh88AN5IA3nY8Pbs7kpy+rdZObsJeTu5fnJ
 w9KNwvrel1nQOTUFkjJvRuLEzpSw26rkGFe2396MEix35nOgRPqkYd4BzCxCwAefBWZDZFyIHdd
 hzmS3vY9JO/LebuHVDz8LxcI50y/klXB9ub1gqjrdtGrYnn3vQS5MMTi8sBM/7ySkq6SZrnFjBc
 T00hb7ve8Dum45RYOMQ5EkZUcm2aeRkXGU5RAOod0RITnMt4JQ2yPivW/Hqp5JKkA4jC5fqdzzH
 oerauxgrx2TMBd2v+ciRaO4t5dtGMCU71Wb23QYzwL03RDXQdxkgNW7U1CXR0A0YVP6lIvfsHLR
 kL3qOqHLpS8StqN118+T09api4D36Cn1YSKNCb0xvq8XhG823CIHfPSKhbnLjLtA/nKFzl/nieX
 MvRzKOVFAIyeiRqA68FXBgipJX4cyWsXnHxBJhKUoOsdX43eqdpHd8wwTAYvOBtU8gmH+IGy3fD
 41bL5lJH+Fcz95AGe9U8CtdvWzHoQz4NOik3hBXohp8LwtT6jmO6HdCAjbt1GPTz1GSRz8MXV7u
 oq5R1xanRptTMB9BpG/hLiyENTDLPkLknssGwZXvT1bYUtamkYr0L95liyeU2TRPpA/Cd/SLGUm
 U9vswwmHWp+MdpQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

__legitimize_mnt() and legitimize_mnt() are called under rcu_read_lock()
and end the mount_lock read section that the caller started with
read_seqbegin(). Annotate them accordingly. The second read_seqretry()
checks the same read section again after we took a reference so hide
that one from the analysis.

While at it, annotate that mntput_no_expire_slowpath() drops the rcu
read lock it is called with.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 93cb2131f499..efa40604ae74 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -780,6 +780,7 @@ static void delayed_free_vfsmnt(struct rcu_head *head)
 
 /* call under rcu_read_lock */
 int __legitimize_mnt(struct vfsmount *bastard, unsigned seq)
+	__must_hold_shared(RCU) __releases_shared(&mount_lock)
 {
 	struct mount *mnt;
 	if (read_seqretry(&mount_lock, seq))
@@ -789,7 +790,8 @@ int __legitimize_mnt(struct vfsmount *bastard, unsigned seq)
 	mnt = real_mount(bastard);
 	mnt_inc_count(mnt);
 	smp_mb();	/* pairs with the smp_mb() in mnt_get_count() */
-	if (likely(!read_seqretry(&mount_lock, seq)))
+	/* Check the same read section again, now that we hold a reference. */
+	if (likely(!context_unsafe(read_seqretry(&mount_lock, seq))))
 		return 0;
 	lock_mount_hash();
 	if (unlikely(bastard->mnt_flags & (MNT_SYNC_UMOUNT | MNT_DOOMED))) {
@@ -804,6 +806,7 @@ int __legitimize_mnt(struct vfsmount *bastard, unsigned seq)
 
 /* call under rcu_read_lock */
 static bool legitimize_mnt(struct vfsmount *bastard, unsigned seq)
+	__must_hold_shared(RCU) __releases_shared(&mount_lock)
 {
 	int res = __legitimize_mnt(bastard, seq);
 	if (likely(!res))
@@ -1417,6 +1420,7 @@ static void delayed_mntput(struct work_struct *unused)
 static DECLARE_DELAYED_WORK(delayed_mntput_work, delayed_mntput);
 
 static void noinline mntput_no_expire_slowpath(struct mount *mnt)
+	__releases_shared(RCU)
 {
 	struct mnt_cover *cover;
 	struct hlist_node *n;

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename*0=0004-namespace-annotate-s_umount-in-vfs_get_tree-and-mount_su;
	filename*1="btree.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:00 +0100
Subject: [PATCH 04/10] namespace: annotate s_umount in vfs_get_tree() and
 mount_subtree()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-4-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=brauner@kernel.org;
 h=from:subject:message-id; bh=WwonyahUrKDZBqkesv+jNKO5nurdrnDgBjAoCFXohqU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIravYEtRKFaUi6mBHIvSDySzWozDlGow8kRMT
 HC6UHvmSQ6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2rwAKCRCOsFbVPuyx
 LZXMD/sE9UGJYw9kgf5+zF+aQnx14YeXRQ2f1zagAfxzY3CjsBdJA1/M1V5lCi5Oq9EOJUSZp6z
 hVYyigfxOXv/A4ynBCYLG9buzNCZZrgnUMFKpndyXVveTf939HSC+96PbM+l6GsW5g2cuOqy/yM
 s3HFfMtJtb0JYeVViajals7dmcgVDVntl3pnMOk6G91pl/4w2udsVMgmPVbsPjLrDRXzjegpJw0
 bLo6VT80853fYmNOyiiPZxB27kZOd7GMNQhrOgduN/cKi7W48hzUqa93vsLqTMMV0GQ2M71GwrZ
 dWOYFo5qw7COjcNHAsUNqfKEUt5fUf1RUsTRsNtcxFTPb+ohcpZiWAefWNjSD2lsEEoUe0jNAXM
 9xOrwtnYEBuAy23X5kg/ttgBi0fP1k86qlzXvn3FlLsw3FHno+O2nT8BmnK8n6T3LSRUJPzAnQw
 /MK7Gytf0kCr6ZYATEFRf+pVp7NZyO72AWt6pVzWPu9qch47GHWmwmV7V2Ea9VZmdVG5J/vpAs7
 F9PtSjTiIcDW5fsk9FuDImWovcH8ezNGPDHmWMAOFQLtR47+BUqp4FHOW7jH/GTjiZ87SIbxB8l
 yA851V4AOdp5P2R8lBILGlpld00hxYJZEOHj1qvnAuZps0QCe0fqCmunHmukPAauSixSw/BtD39
 L+odFsVNWdKvYFQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

vfs_get_tree() returns with s_umount of the new superblock held on
success. Annotate the declaration so the analysis can follow
fc_mount(). mount_subtree() returns with s_umount held as well but on
the superblock of the returned dentry. That can't be expressed so mark
it as context unsafe.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c             | 1 +
 include/linux/fs_context.h | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index efa40604ae74..82cdcae578c2 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4553,6 +4553,7 @@ struct mnt_namespace *copy_mnt_ns(u64 flags, struct mnt_namespace *ns,
 }
 
 struct dentry *mount_subtree(struct vfsmount *m, const char *name)
+	__context_unsafe(/* returns with s_umount held on success */)
 {
 	struct mount *mnt = real_mount(m);
 	struct mnt_namespace *ns;
diff --git a/include/linux/fs_context.h b/include/linux/fs_context.h
index d1727dffecc5..4ab32e940672 100644
--- a/include/linux/fs_context.h
+++ b/include/linux/fs_context.h
@@ -144,7 +144,8 @@ static inline int vfs_parse_fs_string(struct fs_context *fc, const char *key,
 int vfs_parse_monolithic_sep(struct fs_context *fc, void *data,
 			     char *(*sep)(char **));
 extern int generic_parse_monolithic(struct fs_context *fc, void *data);
-extern int vfs_get_tree(struct fs_context *fc);
+extern int vfs_get_tree(struct fs_context *fc)
+	__cond_acquires(0, &fc->root->d_sb->s_umount);
 extern void put_fs_context(struct fs_context *fc);
 extern int vfs_parse_fs_param_source(struct fs_context *fc,
 				     struct fs_parameter *param);

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0005-namespace-annotate-namespace_sem.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:01 +0100
Subject: [PATCH 05/10] namespace: annotate namespace_sem
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-5-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3894; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nebwveVJ4r5/MiBpigI3MceccmZ1ghkNoGL62ppX9zo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIraxTk7b/GVbeQFSWlE84TuCVERdpvPl6fs2p
 4m/c9sXqYCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2sQAKCRCOsFbVPuyx
 LZFBD/93+8piA88lh2Ra1iQta952W08rSfqxeEgt0apnojJup7iU58slJzI26uAG7oQQdPWe1gN
 0Oys/plYB7ckfMZSJ3M15E7og4wTlEywxZZSLhbQHbfUn992IOwnweOOW6xzqkAIuxosBv58wl3
 3zt0lWagrafKUmy++ECKKc8f15YiNc7WcEvbMbhlBQQGxyx9rmGd6M8kV2HpunDrBRopPf0U+PC
 Ej5GyMsIOFq6X1o89uJh1U/rhZHw9OtppZP81456MSP+/OBnA+wSad4dbnH/97JEDWjZLCPvp4y
 iR7rRWZNc9S2jpZqJzHwkYo1KeVCQeRfRrorpIHsslMvxpK8adX2BxxoKi2FoVZqnBEO9OmyQi+
 toELnfwOjQuDnCkAG+NSuz0GFubzILvSqjbay5OAr4JMsHKfbBiwu4jHyseo2M6mlV5gN1wtrpd
 6tQGL656g3pQvDKe0XRT1GznRfaoiI+s8ibpYAd+g+IyxwYkzef3c0bje6pEVXUbjem0bQktple
 gAIa9PTphHUyzVAEgaWI1N6XKixh+4ZiveeCrXOe5ZlIhr5bpzULCfUm26Pt+UGMEbxGDoYrsnQ
 KJgPjTvsNxAqMUJDeo6GGqyMZcOk6TTpsxcnDzeIb+1Z2Zr7ThkMpI8dyZy2R+GSufwlhOe+Oc6
 LY6p1Grf2bvYLDw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Annotate namespace_lock(), namespace_unlock(), the namespace_sem guards
and the iterator for /proc/<pid>/mount*.

do_lock_mount(), lock_mount_exact() and unlock_mount() only take or drop
namespace_sem if nothing failed. That can't be expressed. So mark them
as context unsafe and annotate them as if they always take and drop
namespace_sem. That's wrong for the error cases but good enough for the
callers.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 82cdcae578c2..6e591c0aaa4f 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -87,11 +87,15 @@ static HLIST_HEAD(unmounted);	/* protected by namespace_sem */
 static LIST_HEAD(ex_mountpoints); /* protected by namespace_sem */
 static struct mnt_namespace *emptied_ns; /* protected by namespace_sem */
 
-static inline void namespace_lock(void);
-static void namespace_unlock(void);
+static inline void namespace_lock(void) __acquires(&namespace_sem);
+static void namespace_unlock(void) __releases(&namespace_sem);
 DEFINE_LOCK_GUARD_0(namespace_excl, namespace_lock(), namespace_unlock())
+DECLARE_LOCK_GUARD_0_ATTRS(namespace_excl, __acquires(&namespace_sem),
+			   __releases(&namespace_sem))
 DEFINE_LOCK_GUARD_0(namespace_shared, down_read(&namespace_sem),
 				      up_read(&namespace_sem))
+DECLARE_LOCK_GUARD_0_ATTRS(namespace_shared, __acquires_shared(&namespace_sem),
+			   __releases_shared(&namespace_sem))
 
 DEFINE_FREE(mntput, struct vfsmount *, if (!IS_ERR(_T)) mntput(_T))
 
@@ -1614,6 +1618,7 @@ static struct mount *mnt_find_id_at_reverse(struct mnt_namespace *ns, u64 mnt_id
 
 /* iterator; we want it to have access to namespace_sem, thus here... */
 static void *m_start(struct seq_file *m, loff_t *pos)
+	__acquires_shared(&namespace_sem)
 {
 	struct proc_mounts *p = m->private;
 	struct mount *mnt;
@@ -1646,6 +1651,7 @@ static void *m_next(struct seq_file *m, void *v, loff_t *pos)
 }
 
 static void m_stop(struct seq_file *m, void *v)
+	__releases_shared(&namespace_sem)
 {
 	up_read(&namespace_sem);
 }
@@ -2872,6 +2878,8 @@ static inline struct mount *where_to_mount(const struct path *path,
 static void do_lock_mount(const struct path *path,
 			  struct pinned_mountpoint *res,
 			  bool beneath)
+	__context_unsafe(/* conditional locking */)
+	__acquires(&namespace_sem) /* overapproximation */
 {
 	int err;
 
@@ -2936,6 +2944,7 @@ static void do_lock_mount(const struct path *path,
 }
 
 static void __unlock_mount(struct pinned_mountpoint *m)
+	__releases(&namespace_sem)
 {
 	inode_unlock(m->mp->m_dentry->d_inode);
 	read_seqlock_excl(&mount_lock);
@@ -2945,6 +2954,8 @@ static void __unlock_mount(struct pinned_mountpoint *m)
 }
 
 static inline void unlock_mount(struct pinned_mountpoint *m)
+	__context_unsafe(/* conditional unlocking */)
+	__releases(&namespace_sem) /* overapproximation */
 {
 	if (!IS_ERR(m->parent))
 		__unlock_mount(m);
@@ -2952,7 +2963,8 @@ static inline void unlock_mount(struct pinned_mountpoint *m)
 
 static void lock_mount_exact(const struct path *path,
 			     struct pinned_mountpoint *mp, bool copy_mount,
-			     unsigned int copy_flags);
+			     unsigned int copy_flags)
+	__acquires(&namespace_sem) /* overapproximation */;
 
 #define LOCK_MOUNT_MAYBE_BENEATH(mp, path, beneath) \
 	struct pinned_mountpoint mp __cleanup(unlock_mount) = {}; \
@@ -4029,6 +4041,7 @@ static int do_new_mount(const struct path *path, const char *fstype,
 static void lock_mount_exact(const struct path *path,
 			     struct pinned_mountpoint *mp, bool copy_mount,
 			     unsigned int copy_flags)
+	__context_unsafe(/* conditional locking */)
 {
 	struct dentry *dentry = path->dentry;
 	int err;

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0006-namespace-enable-context-analysis.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:02 +0100
Subject: [PATCH 06/10] namespace: enable context analysis
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-6-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rR6bAg9/KqXLuZJBaRUSen+InrPYNCshRzH5EjLRBaw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIraydvj7BRGlEg3nlCBF5aKBg1N0aUGl6zpkL
 fieXmQKK36JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2sgAKCRCOsFbVPuyx
 LbIMD/96cibXLIVd3XhWPa8jNdB2dX1uqGAN3DBleUKg/pRv7ByITaz54/0tBJ7eynuLb/Mhyll
 OoCJyJtMQw5tOPPshIzo5kIYEX4bWr/hnv4Tuhp+8PGDJHs5KXCPvWt3eYrcewNwOePq2AYMwhR
 rcUVAnfHuVb3zD+baT4slIia0ocBg+pLd7zonvrf4+M1lnUUGb6D9agVcvgt1dL5UHscowfumLd
 UBZ8siSPFRG7oGzZjC7FHywFOzlDZ3+7ZrRq17HeVlkl0D6LNtoCrPn3zu7jxCS4s7jPoF1NitR
 mxELOZU9YUoY+H8oPnulLQX405cnjUexsKr+A9RVQfFy9W5kRRX1Kdf6E37bcmRaKWLgNFokEGr
 r3JXU4aiw5DZbujWq9NN6fsZQtZ5sZ8TEOdtVFib8Os4pMxGr9kdhKSzvod4wLwkHBgnckRTz/g
 0kOPRjWchA/YAyLE98KzOnHKVUR118fwUmgZOJ6liMJYUFX3JLDgrLtNkC2pxywEy0TOW7Q8/v0
 DGo5hx7eORkROfYPYO5LndyuH73jaKjnZCaPh2kjRSLV3B/3mkchNK3O4GmXJlniLgrZ3LsAZ4h
 MJHWaAUuUWO6LUhNfXxpLj9hKEJOi3/ABsJyW0DHcqR+ymBNlMc82JcUXw3dKFIHzHdDSHQGyyY
 TUS7YzD1tuktkhg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

With the previous patches namespace.c builds without context analysis
warnings. So let the compiler check its locking from now on.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/Makefile b/fs/Makefile
index 16f1108b64e1..427c04298f17 100644
--- a/fs/Makefile
+++ b/fs/Makefile
@@ -6,6 +6,7 @@
 # Rewritten to use lists instead of if-statements.
 # 
 
+CONTEXT_ANALYSIS_namespace.o := y
 
 obj-y :=	open.o read_write.o file_table.o super.o \
 		char_dev.o stat.o exec.o pipe.o namei.o fcntl.o \

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0007-mm-add-a-nofault-context.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:03 +0100
Subject: [PATCH 07/10] mm: add a NOFAULT context
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-7-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2852; i=brauner@kernel.org;
 h=from:subject:message-id; bh=HYdiRl7W/yqqlhX6wrRP2TJs0xigyJ87VdTsdpmgymw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIra0z4+PTzRAYRBG/nuJFst0SprnSkVziFBd6
 7KXyddLNcGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2tAAKCRCOsFbVPuyx
 La4WD/9jEOwfXJzOIXdt42o0Nw56s7NLvlEw5dJW1mvBRJIbBdHMjeT7d6m1PzMy1OQpzptc7MK
 hq8qtFHT/bxdbmr8UDSbW+WUNbNrdyK5vHPGsa/H5jFhd84Ys4SJreoO10YMrsr5NnNCEQyAMcj
 QdVfKdM+/DgtKjo3u3m+lzwisEzu2WQ2hgLXv47/G0nrBCjV4Fl+1hfK0I6boXzLA3T39TKbsEg
 slonY3ENavge7Af+LEnmgVbxcjQA15OSI1ggBSl4SJwRu3/nzs4LoW1eEsqZcBK3qYTWSJpX+3k
 8AFIz+dR62k5X9k3JFBRqX11SgY41Vs0ojYiB6aiySKRDo0Ntr2Ab3BK3hZ1irlsN7fHH06YF1I
 1y60OtdnCmLw1DX3Myl0+QcRRI1HeqHTs12xszDZFCzUZYyIWRPegBsYwGBhl38DWqUwhuqpBxb
 KUDHU0MobV4UXKlvuCXb8UHEXE7ulfopfAtW1uegExeM7+YVw4V1YZlIWwyaJF9KsBkDoN9Fw7u
 tp51B0ZSg5BnL0gocs9hZzGul4FeQZfp/7v+5Fee6u5psL/aQQ9w96TBl1hH6WLg1M5vTgopA91
 ZREyXI3wHsE0k3E6zcFfcvetwbSRqbVBHkbjE5DrrvfRQoZSiZYbeJnrAaF7G43k2CYo9Hct6em
 6vU/SYpzyeM4nug==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A page fault on user memory can block for as long as userspace wants.
The memory might be backed by FUSE or be registered with userfaultfd.
So a page fault while holding a lock that the rest of the system
depends on stalls everyone that wants that lock. For some locks we
really don't want to take any page faults at all.

Add a NOFAULT context for the context analysis. Locks that must not be
held across page faults enter NOFAULT when they are taken and leave it
when they are dropped. Everything that may fault requires that NOFAULT
isn't held. Start with might_fault(). NOFAULT is recursive so such
locks can nest.

The analysis only sees direct calls. So a helper that faults further
down needs to be marked as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/kernel.h  |  5 +++--
 include/linux/nofault.h | 20 ++++++++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/include/linux/kernel.h b/include/linux/kernel.h
index 4b11d1dc0a67..66bedc11e98b 100644
--- a/include/linux/kernel.h
+++ b/include/linux/kernel.h
@@ -25,6 +25,7 @@
 #include <linux/log2.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
+#include <linux/nofault.h>
 #include <linux/typecheck.h>
 #include <linux/panic.h>
 #include <linux/printk.h>
@@ -122,10 +123,10 @@ static inline void __might_sleep(const char *file, int line) { }
 
 #if defined(CONFIG_MMU) && \
 	(defined(CONFIG_PROVE_LOCKING) || defined(CONFIG_DEBUG_ATOMIC_SLEEP))
-#define might_fault() __might_fault(__FILE__, __LINE__)
+#define might_fault() ({ might_fault_ctx(); __might_fault(__FILE__, __LINE__); })
 void __might_fault(const char *file, int line);
 #else
-static inline void might_fault(void) { }
+#define might_fault() might_fault_ctx()
 #endif
 
 void do_exit(long error_code) __noreturn;
diff --git a/include/linux/nofault.h b/include/linux/nofault.h
new file mode 100644
index 000000000000..b00bc4e1f7f7
--- /dev/null
+++ b/include/linux/nofault.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_NOFAULT_H
+#define _LINUX_NOFAULT_H
+
+#include <linux/types.h>
+
+/*
+ * A page fault on user memory can wait for userspace for as long as it
+ * wants, e.g., when the memory is backed by a FUSE filesystem or registered
+ * with userfaultfd. A lock that must not be held for that long enters the
+ * NOFAULT context when it is taken. Everything that may fault requires that
+ * NOFAULT isn't active, so the context analysis warns about a page fault
+ * under such a lock.
+ */
+token_context_lock(NOFAULT, __reentrant_ctx_lock);
+
+/* Called by might_fault() and everything else that may fault. */
+static __always_inline void might_fault_ctx(void) __must_not_hold(NOFAULT) { }
+
+#endif /* _LINUX_NOFAULT_H */

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0008-uaccess-annotate-user-access-for-nofault.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:04 +0100
Subject: [PATCH 08/10] uaccess: annotate user access for NOFAULT
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-8-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=7321; i=brauner@kernel.org;
 h=from:subject:message-id; bh=qfNQ8J5HOY+J9efpH2nHXTMDKSI9sqZ0ehL+kRV3IpI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIra13qfcboLaLw3+UpqGjKuerJqU9UEHRYLZR
 DKHV3QyBkSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2tQAKCRCOsFbVPuyx
 Le9cEADBKlihv43HqFzJuD8OUFSLA0i5hxNjZl6tKfC7izGyKgj73z++7f8aEoF3zSStJNTuXp3
 UE9N7qDbsvoCdbYFWY7MxcSpYGXzUyT/iHUlr9mJQ8M2tiL1AqE3odYHPlUMHxSF5Fu+OIYVXUf
 I10wHm26BNADCz+cGYHXhYVFaZNjuzrgaHJeyd1lfnGGbW12mCi7uRhjQwSaWzWrw3iIguRoqNQ
 GRFLOL+jt+t7jnWZC0Lz10qigB+8gwFqA/1xlBCD42hwV08Qsc3REzjlBU0mVsO6MO14gyq46Vt
 KWRPjyLO+4HaigfIMr+Q0iNW14Cl7LYrMLBiQSwXxmc9N987bJwio/JwfGcgkdrohoE7DrCUWML
 ls0CfAXZvRTaA+w+BZcYN+rMTqTlIyYVkIKjwzRDIMmPcmbbUfRTz6ZUXmfBIH2MC1MroS5JB8g
 7rn5A8T5s0x64Ti9f26KoOPwE+IINlXFkVXOL8famATWgmlofmRzAGdsytK1SiXhvvJ1xvcW3sk
 r/NBTefOvxLItLcFLvRDYQp3b1hd71kjNF9Esv7Srt8E1dz+j903xkYC2ffsdQSk3WvYmyujTUC
 in9k3cLuJ1zYR61MuR94CZvzQgAKDVYruE4b2SrPJl2i/XFz7VIAvxyRaR54orS8EeJbhJq3eXA
 neDLaMMmNPcfdRw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Annotate copy_{from,to}_user(), __copy_{from,to}_user(),
copy_struct_{from,to}_user() and user_access_begin() so that the
context analysis can catch user access under NOFAULT locks. They are
inline functions and the analysis looks at each function by itself. So
the caller doesn't see the might_fault() in them and they need to be
marked themselves. masked_user_access_begin() on x86 and the generic
user_access_begin() are macros and simply call might_fault_ctx().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/arm64/include/asm/uaccess.h   | 2 ++
 arch/powerpc/include/asm/uaccess.h | 3 +++
 arch/riscv/include/asm/uaccess.h   | 2 ++
 arch/x86/include/asm/uaccess.h     | 2 ++
 arch/x86/include/asm/uaccess_64.h  | 1 +
 include/linux/uaccess.h            | 9 ++++++++-
 6 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..93505cec6810 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -16,6 +16,7 @@
  */
 #include <linux/bitops.h>
 #include <linux/kasan-checks.h>
+#include <linux/nofault.h>
 #include <linux/string.h>
 
 #include <asm/asm-extable.h>
@@ -412,6 +413,7 @@ extern unsigned long __must_check __arch_copy_to_user(void __user *to, const voi
 })
 
 static __must_check __always_inline bool user_access_begin(const void __user *ptr, size_t len)
+	__must_not_hold(NOFAULT)
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
diff --git a/arch/powerpc/include/asm/uaccess.h b/arch/powerpc/include/asm/uaccess.h
index 49039074b33f..3ff8c3997026 100644
--- a/arch/powerpc/include/asm/uaccess.h
+++ b/arch/powerpc/include/asm/uaccess.h
@@ -2,6 +2,7 @@
 #ifndef _ARCH_POWERPC_UACCESS_H
 #define _ARCH_POWERPC_UACCESS_H
 
+#include <linux/nofault.h>
 #include <linux/sizes.h>
 
 #include <asm/processor.h>
@@ -464,6 +465,7 @@ extern size_t copy_from_user_flushcache(void *dst, const void __user *src, size_
 
 static __must_check __always_inline bool __user_access_begin(const void __user *ptr, size_t len,
 							     unsigned long dir)
+	__must_not_hold(NOFAULT)
 {
 	if (unlikely(!access_ok(ptr, len)))
 		return false;
@@ -548,6 +550,7 @@ static inline void __user *mask_user_address(const void __user *ptr)
 
 static __always_inline void __user *__masked_user_access_begin(const void __user *p,
 							       unsigned long dir)
+	__must_not_hold(NOFAULT)
 {
 	void __user *ptr = mask_user_address(p);
 
diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..95f874873a28 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -50,6 +50,7 @@ static inline unsigned long __untagged_addr_remote(struct mm_struct *mm, unsigne
 #ifdef CONFIG_MMU
 #include <linux/errno.h>
 #include <linux/compiler.h>
+#include <linux/nofault.h>
 #include <linux/thread_info.h>
 #include <asm/byteorder.h>
 #include <asm/extable.h>
@@ -454,6 +455,7 @@ unsigned long __must_check clear_user(void __user *to, unsigned long n)
 	__put_user_nocheck(*((type *)(src)), (__force __user type *)(dst), err_label)
 
 static __must_check __always_inline bool user_access_begin(const void __user *ptr, size_t len)
+	__must_not_hold(NOFAULT)
 {
 	if (unlikely(!access_ok(ptr, len)))
 		return 0;
diff --git a/arch/x86/include/asm/uaccess.h b/arch/x86/include/asm/uaccess.h
index a727ef8084f4..69051f8ea223 100644
--- a/arch/x86/include/asm/uaccess.h
+++ b/arch/x86/include/asm/uaccess.h
@@ -10,6 +10,7 @@
 #include <linux/mm_types.h>
 #include <linux/string.h>
 #include <linux/mmap_lock.h>
+#include <linux/nofault.h>
 #include <asm/asm.h>
 #include <asm/page.h>
 #include <asm/smap.h>
@@ -462,6 +463,7 @@ extern struct movsl_mask {
  * user_access_begin/end() pair.
  */
 static __must_check __always_inline bool user_access_begin(const void __user *ptr, size_t len)
+	__must_not_hold(NOFAULT)
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..03d0c849fb87 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -74,6 +74,7 @@ static inline void __user *mask_user_address(const void __user *ptr)
 #define masked_user_access_begin(x) ({				\
 	auto __masked_ptr = (x);				\
 	__masked_ptr = mask_user_address(__masked_ptr);		\
+	might_fault_ctx();					\
 	__uaccess_begin(); __masked_ptr; })
 
 /*
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..5c54f0ac73ab 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -6,6 +6,7 @@
 #include <linux/fault-inject-usercopy.h>
 #include <linux/instrumented.h>
 #include <linux/minmax.h>
+#include <linux/nofault.h>
 #include <linux/nospec.h>
 #include <linux/sched.h>
 #include <linux/ucopysize.h>
@@ -109,6 +110,7 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
 
 static __always_inline __must_check unsigned long
 __copy_from_user(void *to, const void __user *from, unsigned long n)
+	__must_not_hold(NOFAULT)
 {
 	unsigned long res;
 
@@ -147,6 +149,7 @@ __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
 
 static __always_inline __must_check unsigned long
 __copy_to_user(void __user *to, const void *from, unsigned long n)
+	__must_not_hold(NOFAULT)
 {
 	might_fault();
 	if (should_fail_usercopy())
@@ -216,6 +219,7 @@ _copy_to_user(void __user *, const void *, unsigned long);
 
 static __always_inline unsigned long __must_check
 copy_from_user(void *to, const void __user *from, unsigned long n)
+	__must_not_hold(NOFAULT)
 {
 	if (!check_copy_size(to, n, false))
 		return n;
@@ -224,6 +228,7 @@ copy_from_user(void *to, const void __user *from, unsigned long n)
 
 static __always_inline unsigned long __must_check
 copy_to_user(void __user *to, const void *from, unsigned long n)
+	__must_not_hold(NOFAULT)
 {
 	if (!check_copy_size(from, n, true))
 		return n;
@@ -392,6 +397,7 @@ extern __must_check int check_zeroed_user(const void __user *from, size_t size);
 static __always_inline __must_check int
 copy_struct_from_user(void *dst, size_t ksize, const void __user *src,
 		      size_t usize)
+	__must_not_hold(NOFAULT)
 {
 	size_t size = min(ksize, usize);
 	size_t rest = max(ksize, usize) - size;
@@ -489,6 +495,7 @@ copy_struct_from_user(void *dst, size_t ksize, const void __user *src,
 static __always_inline __must_check int
 copy_struct_to_user(void __user *dst, size_t usize, const void *src,
 		    size_t ksize, bool *ignored_trailing)
+	__must_not_hold(NOFAULT)
 {
 	size_t size = min(ksize, usize);
 	size_t rest = max(ksize, usize) - size;
@@ -685,7 +692,7 @@ do {							\
 #endif /* arch_unsafe_get_user */
 
 #else /* user_access_begin */
-#define user_access_begin(ptr,len) access_ok(ptr, len)
+#define user_access_begin(ptr, len) ({ might_fault_ctx(); access_ok(ptr, len); })
 #define user_access_end() do { } while (0)
 #define unsafe_op_wrap(op, err) do { if (unlikely(op)) goto err; } while (0)
 #define unsafe_get_user(x,p,e) unsafe_op_wrap(__get_user(x,p),e)

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0009-mm-annotate-gup-mmap_lock-and-fault_in_-for-nofault.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:05 +0100
Subject: [PATCH 09/10] mm: annotate GUP, mmap_lock and fault_in_*() for
 NOFAULT
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-9-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=8654; i=brauner@kernel.org;
 h=from:subject:message-id; bh=x20bLJC8IvAMSn0Xm0A25OqMpOEzMUeLRzgfvNVyr84=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIra3+lEjMNWQuPK2bm8BMXLHt77tpCMyZ/zcI
 Mw4IvvkYKeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2twAKCRCOsFbVPuyx
 Lb5RD/9lrmj36frIx+KOLRovWDzqsZpeN10LuFVbUayLwUJuNOZxAIzkhzob5ACa6JivLigYmqO
 4aQRgJ80RHOEO5IAfZ+BkrSl+UPYD50kw2oB24/kcH7jZ8jVzxc6Wj2hzQMppg6F5OUpqYwd1OV
 BEGey1Bew8/humb+vD8THbuM8F/SjLYCnL3QIHQPu/8Y0+ctXY6RQswWhDBrDn2AA5nbUQnU1ID
 JmoQhujn399IuuNnr9NW2myAC7FywIbi89U1foepbC1QjlE4Kru9ONfg+vJAXzqhAcnNAivpPuM
 xWgp8lmewCy3rwHHsDSyaoCqtrJSxwuwSRJ2UtTGxEZaXvxlQXdcZOkWhueNYQMj27vsmOfyXVq
 5W0fJ4fN/sS4eGGdRysL46PTg1XLD0vIE36/P2+g174+NhU58L8gC+Z6je36K7bSzH/TdUuZQuq
 2JpjOT0D7Xh4rbBH9263f3YBS/Wj6T2TBefttHkd5tG3rqIQ3duw8Yqcdst0gFNehILLsHfmzQ8
 bNhjlFEwzs2zBmKLeMVfBR224QSWObf6y0FMOOTJAYq0FpV1bPeAQ8/rGDfgUE+CZNckRpAQdGI
 0tpKhQqYFndtgL3GV15cN1pBP/JD1Z0LK6K0vA56hhWr527wORG6avLX12lp0oLqCIhrGdozBuE
 QJQuc7jrlLXb4+A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

GUP, the fault_in_*() helpers and memdup_user() and friends fault in
user memory. Taking mmap_lock can wait for a page fault in another
thread that holds it. Annotate all of them so that the context analysis
can catch them under NOFAULT locks. mmap_read_trylock() is fine.

The mmap_lock guards take the lock in a constructor that the analysis
doesn't check. Annotate the constructor of each guard as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/mm.h        | 24 ++++++++++++++++--------
 include/linux/mmap_lock.h | 15 +++++++++++++++
 include/linux/pagemap.h   | 13 +++++++++----
 include/linux/string.h    | 11 +++++++----
 4 files changed, 47 insertions(+), 16 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..7d3349a0e054 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -10,6 +10,7 @@
 #include <linux/bug.h>
 #include <linux/list.h>
 #include <linux/mmzone.h>
+#include <linux/nofault.h>
 #include <linux/rbtree.h>
 #include <linux/atomic.h>
 #include <linux/debug_locks.h>
@@ -3553,11 +3554,11 @@ int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 long get_user_pages_remote(struct mm_struct *mm,
 			   unsigned long start, unsigned long nr_pages,
 			   unsigned int gup_flags, struct page **pages,
-			   int *locked);
+			   int *locked) __must_not_hold(NOFAULT);
 long pin_user_pages_remote(struct mm_struct *mm,
 			   unsigned long start, unsigned long nr_pages,
 			   unsigned int gup_flags, struct page **pages,
-			   int *locked);
+			   int *locked) __must_not_hold(NOFAULT);
 
 /*
  * Retrieves a single page alongside its VMA. Does not support FOLL_NOWAIT.
@@ -3566,6 +3567,7 @@ static inline struct page *get_user_page_vma_remote(struct mm_struct *mm,
 						    unsigned long addr,
 						    int gup_flags,
 						    struct vm_area_struct **vmap)
+	__must_not_hold(NOFAULT)
 {
 	struct page *page;
 	struct vm_area_struct *vma;
@@ -3590,22 +3592,28 @@ static inline struct page *get_user_page_vma_remote(struct mm_struct *mm,
 }
 
 long get_user_pages(unsigned long start, unsigned long nr_pages,
-		    unsigned int gup_flags, struct page **pages);
+		    unsigned int gup_flags, struct page **pages)
+	__must_not_hold(NOFAULT);
 long pin_user_pages(unsigned long start, unsigned long nr_pages,
-		    unsigned int gup_flags, struct page **pages);
+		    unsigned int gup_flags, struct page **pages)
+	__must_not_hold(NOFAULT);
 long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
-		    struct page **pages, unsigned int gup_flags);
+		    struct page **pages, unsigned int gup_flags)
+	__must_not_hold(NOFAULT);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
-		    struct page **pages, unsigned int gup_flags);
+		    struct page **pages, unsigned int gup_flags)
+	__must_not_hold(NOFAULT);
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
 		      pgoff_t *offset);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
 int get_user_pages_fast(unsigned long start, int nr_pages,
-			unsigned int gup_flags, struct page **pages);
+			unsigned int gup_flags, struct page **pages)
+	__must_not_hold(NOFAULT);
 int pin_user_pages_fast(unsigned long start, int nr_pages,
-			unsigned int gup_flags, struct page **pages);
+			unsigned int gup_flags, struct page **pages)
+	__must_not_hold(NOFAULT);
 void folio_add_pin(struct folio *folio);
 
 int account_locked_vm(struct mm_struct *mm, unsigned long pages, bool inc);
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index 9ccbbcbd7aca..c7013b59bc99 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -8,6 +8,7 @@ extern int rcuwait_wake_up(struct rcuwait *w);
 #include <linux/lockdep.h>
 #include <linux/mm_types.h>
 #include <linux/mmdebug.h>
+#include <linux/nofault.h>
 #include <linux/rwsem.h>
 #include <linux/tracepoint-defs.h>
 #include <linux/types.h>
@@ -543,6 +544,7 @@ static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 }
 
 static inline void mmap_write_lock(struct mm_struct *mm)
+	__must_not_hold(NOFAULT)
 {
 	__mmap_lock_trace_start_locking(mm, true);
 	down_write(&mm->mmap_lock);
@@ -551,6 +553,7 @@ static inline void mmap_write_lock(struct mm_struct *mm)
 }
 
 static inline void mmap_write_lock_nested(struct mm_struct *mm, int subclass)
+	__must_not_hold(NOFAULT)
 {
 	__mmap_lock_trace_start_locking(mm, true);
 	down_write_nested(&mm->mmap_lock, subclass);
@@ -559,6 +562,7 @@ static inline void mmap_write_lock_nested(struct mm_struct *mm, int subclass)
 }
 
 static inline int __must_check mmap_write_lock_killable(struct mm_struct *mm)
+	__must_not_hold(NOFAULT)
 {
 	int ret;
 
@@ -611,6 +615,7 @@ static inline void mmap_write_downgrade(struct mm_struct *mm)
 }
 
 static inline void mmap_read_lock(struct mm_struct *mm)
+	__must_not_hold(NOFAULT)
 {
 	__mmap_lock_trace_start_locking(mm, false);
 	down_read(&mm->mmap_lock);
@@ -618,6 +623,7 @@ static inline void mmap_read_lock(struct mm_struct *mm)
 }
 
 static inline int __must_check mmap_read_lock_killable(struct mm_struct *mm)
+	__must_not_hold(NOFAULT)
 {
 	int ret;
 
@@ -643,6 +649,15 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
 	up_read(&mm->mmap_lock);
 }
 
+/*
+ * The guard constructors aren't analysed. Give them the contract of
+ * mmap_read_lock() and mmap_write_lock() so guards are checked as well.
+ */
+static __always_inline struct mm_struct *
+class_mmap_read_lock_constructor(struct mm_struct *_T) __must_not_hold(NOFAULT);
+static __always_inline struct mm_struct *
+class_mmap_write_lock_constructor(struct mm_struct *_T) __must_not_hold(NOFAULT);
+
 DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
 	     mmap_read_lock(_T), mmap_read_unlock(_T))
 DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..95f7322d4317 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -8,6 +8,7 @@
 #include <linux/mm.h>
 #include <linux/fs.h>
 #include <linux/list.h>
+#include <linux/nofault.h>
 #include <linux/highmem.h>
 #include <linux/compiler.h>
 #include <linux/uaccess.h>
@@ -1334,10 +1335,14 @@ int folio_wait_private_2_killable(struct folio *folio);
 /*
  * Fault in userspace address range.
  */
-size_t fault_in_writeable(char __user *uaddr, size_t size);
-size_t fault_in_subpage_writeable(char __user *uaddr, size_t size);
-size_t fault_in_safe_writeable(const char __user *uaddr, size_t size);
-size_t fault_in_readable(const char __user *uaddr, size_t size);
+size_t fault_in_writeable(char __user *uaddr, size_t size)
+	__must_not_hold(NOFAULT);
+size_t fault_in_subpage_writeable(char __user *uaddr, size_t size)
+	__must_not_hold(NOFAULT);
+size_t fault_in_safe_writeable(const char __user *uaddr, size_t size)
+	__must_not_hold(NOFAULT);
+size_t fault_in_readable(const char __user *uaddr, size_t size)
+	__must_not_hold(NOFAULT);
 
 int add_to_page_cache_lru(struct page *page, struct address_space *mapping,
 		pgoff_t index, gfp_t gfp);
diff --git a/include/linux/string.h b/include/linux/string.h
index 6cb5cdd01158..b8e22997bbbf 100644
--- a/include/linux/string.h
+++ b/include/linux/string.h
@@ -8,16 +8,19 @@
 #include <linux/compiler.h>	/* for inline */
 #include <linux/types.h>	/* for size_t */
 #include <linux/stddef.h>	/* for NULL */
+#include <linux/nofault.h>	/* for NOFAULT */
 #include <linux/err.h>		/* for ERR_PTR() */
 #include <linux/errno.h>	/* for E2BIG */
 #include <linux/overflow.h>	/* for check_mul_overflow() */
 #include <linux/stdarg.h>
 #include <uapi/linux/string.h>
 
-extern char *strndup_user(const char __user *, long);
-extern void *memdup_user(const void __user *, size_t) __realloc_size(2);
-extern void *vmemdup_user(const void __user *, size_t) __realloc_size(2);
-extern void *memdup_user_nul(const void __user *, size_t);
+extern char *strndup_user(const char __user *, long) __must_not_hold(NOFAULT);
+extern void *memdup_user(const void __user *, size_t) __realloc_size(2)
+	__must_not_hold(NOFAULT);
+extern void *vmemdup_user(const void __user *, size_t) __realloc_size(2)
+	__must_not_hold(NOFAULT);
+extern void *memdup_user_nul(const void __user *, size_t) __must_not_hold(NOFAULT);
 
 /**
  * memdup_array_user - duplicate array from user space

-- 
2.53.0


--6ao2idmidj3vzgzl
Content-Type: message/rfc822
Content-Disposition: attachment;
	filename="0010-namespace-don-t-allow-page-faults-under-namespace_sem.eml"

From: Christian Brauner <brauner@kernel.org>
Date: Wed, 16 Dec 2026 17:05:06 +0100
Subject: [PATCH 10/10] namespace: don't allow page faults under
 namespace_sem
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-work-nofault-context_analysis-v1-10-b963208a81bd@kernel.org>
References: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
In-Reply-To: <20261216-work-nofault-context_analysis-v1-0-b963208a81bd@kernel.org>
To: "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=7154; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ZgJEYBctipinfEzsR/F795VkBqBMiYD+TmnwlQUlJNQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIra5s482Mba/8EEgGIX+bDv0g6Uio5ifDLFkT
 GOtD/X18ySJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayK2uQAKCRCOsFbVPuyx
 LRpcEAC4I1T5JZHIX3EZV5NMPvcdmRCF5+qB6YXgipZEl0VT30/EscMcK2k32vfJqaeksBg8jZ+
 rZJskUmf2NLABTHWAmUkx60NNdilf3keZUBfqeUjcPR5dZ4o7A1ffWxe+2Rx4NV+tWaDxpHwpR3
 zOhwMcSUOSGXCifHggCF9QyRapUo5NhvkvIYldo2trb07JOGRlNlBAgvrAxo504yo62lOhBgsPf
 PmkyPI7O0TfNJyjTPkCitINfFw8c5yBYr8UBq9EjTtsDM1Ub946fQJYvlvUam0WkcQ8Bd6EJBMZ
 W+b7qGbx2/iUEgEZ1CfUWrNyBpsrt92VqMyzuOWWa3SQ1jxDJU2gVYT8IbPQKqHyn5IFiH/35pW
 ll0uPacH5a9DfJJbhbk3GN0VEaVMs3LbVvxDOxN3m0vV0SVYI+dIEnSz0Cmf1u0rc27e1Ezxcz+
 TIghi0TtM9Jg9NQmRFMUihtZHUqlQ+6DiGxxQYuhpWAlt9/h6dta1GZEPnezOR7ygpNk0ZXcPMR
 DrTO2tGkEoWtRX6tCPRes2LyVacMB7zukArECTUJzUDMlln0tPcVoe/XRuSmeLko4deHNw/44Lq
 2Bb2u7HPxXz+DvB+xD+moLGLYbwb/KZrYdKt1W65SnXiIRw7+/XBtv05Xdn+FYJV8wVnL+baYR8
 3xTbvgYxJqjSnxg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

namespace_sem is taken by every mount and unmount, by statmount() and
listmount(), and by everyone reading /proc/<pid>/mount*. If we fault
while holding it, e.g., because we copy to user memory backed by FUSE,
all of that stalls for as long as the FUSE server wants. We've fixed
that before in commit cb54ef4f050e ("fs: don't copy to userspace under
namespace semaphore") and we don't want it to come back.

Let namespace_sem enter NOFAULT. Add namespace_lock_shared() and
namespace_unlock_shared() for the read side and namespace_assert_held()
for the functions that only assert it. With that the compiler warns
about anything that may fault under namespace_sem in namespace.c.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 73 ++++++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 53 insertions(+), 20 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 6e591c0aaa4f..e2b2c8e7c558 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -87,15 +87,46 @@ static HLIST_HEAD(unmounted);	/* protected by namespace_sem */
 static LIST_HEAD(ex_mountpoints); /* protected by namespace_sem */
 static struct mnt_namespace *emptied_ns; /* protected by namespace_sem */
 
-static inline void namespace_lock(void) __acquires(&namespace_sem);
-static void namespace_unlock(void) __releases(&namespace_sem);
+/*
+ * namespace_sem is taken by everything that changes or walks the mount tree.
+ * A page fault while it is held would stall all of that, so taking it enters
+ * NOFAULT as well.
+ */
+static inline void namespace_lock(void)
+	__acquires(&namespace_sem) __acquires_shared(NOFAULT);
+static void namespace_unlock(void)
+	__releases(&namespace_sem) __releases_shared(NOFAULT);
+
+static inline void namespace_lock_shared(void)
+	__acquires_shared(&namespace_sem) __acquires_shared(NOFAULT)
+{
+	down_read(&namespace_sem);
+	__acquire_shared(NOFAULT);
+}
+
+static inline void namespace_unlock_shared(void)
+	__releases_shared(&namespace_sem) __releases_shared(NOFAULT)
+{
+	__release_shared(NOFAULT);
+	up_read(&namespace_sem);
+}
+
+/* rwsem_assert_held() for namespace_sem, which also means NOFAULT is active */
+static inline void namespace_assert_held(void)
+	__assumes_shared_ctx_lock(&namespace_sem) __assumes_shared_ctx_lock(NOFAULT)
+{
+	rwsem_assert_held(&namespace_sem);
+}
+
 DEFINE_LOCK_GUARD_0(namespace_excl, namespace_lock(), namespace_unlock())
-DECLARE_LOCK_GUARD_0_ATTRS(namespace_excl, __acquires(&namespace_sem),
-			   __releases(&namespace_sem))
-DEFINE_LOCK_GUARD_0(namespace_shared, down_read(&namespace_sem),
-				      up_read(&namespace_sem))
-DECLARE_LOCK_GUARD_0_ATTRS(namespace_shared, __acquires_shared(&namespace_sem),
-			   __releases_shared(&namespace_sem))
+DECLARE_LOCK_GUARD_0_ATTRS(namespace_excl,
+			   __acquires(&namespace_sem) __acquires_shared(NOFAULT),
+			   __releases(&namespace_sem) __releases_shared(NOFAULT))
+DEFINE_LOCK_GUARD_0(namespace_shared, namespace_lock_shared(),
+			namespace_unlock_shared())
+DECLARE_LOCK_GUARD_0_ATTRS(namespace_shared,
+			   __acquires_shared(&namespace_sem) __acquires_shared(NOFAULT),
+			   __releases_shared(&namespace_sem) __releases_shared(NOFAULT))
 
 DEFINE_FREE(mntput, struct vfsmount *, if (!IS_ERR(_T)) mntput(_T))
 
@@ -1618,12 +1649,12 @@ static struct mount *mnt_find_id_at_reverse(struct mnt_namespace *ns, u64 mnt_id
 
 /* iterator; we want it to have access to namespace_sem, thus here... */
 static void *m_start(struct seq_file *m, loff_t *pos)
-	__acquires_shared(&namespace_sem)
+	__acquires_shared(&namespace_sem) __acquires_shared(NOFAULT)
 {
 	struct proc_mounts *p = m->private;
 	struct mount *mnt;
 
-	down_read(&namespace_sem);
+	namespace_lock_shared();
 
 	mnt = mnt_find_id_at(p->ns, *pos);
 	if (mnt)
@@ -1651,9 +1682,9 @@ static void *m_next(struct seq_file *m, void *v, loff_t *pos)
 }
 
 static void m_stop(struct seq_file *m, void *v)
-	__releases_shared(&namespace_sem)
+	__releases_shared(&namespace_sem) __releases_shared(NOFAULT)
 {
-	up_read(&namespace_sem);
+	namespace_unlock_shared();
 }
 
 static int m_show(struct seq_file *m, void *v)
@@ -1716,12 +1747,12 @@ EXPORT_SYMBOL(may_umount_tree);
 int may_umount(struct vfsmount *mnt)
 {
 	int ret = 1;
-	down_read(&namespace_sem);
+	namespace_lock_shared();
 	lock_mount_hash();
 	if (propagate_mount_busy(real_mount(mnt), 2))
 		ret = 0;
 	unlock_mount_hash();
-	up_read(&namespace_sem);
+	namespace_unlock_shared();
 	return ret;
 }
 
@@ -1796,6 +1827,7 @@ static void namespace_unlock(void)
 	} else {
 		up_write(&namespace_sem);
 	}
+	__release_shared(NOFAULT);
 	if (unlikely(ns)) {
 		/* Make sure we notice when we leak mounts. */
 		VFS_WARN_ON_ONCE(!mnt_ns_empty(ns));
@@ -1818,6 +1850,7 @@ static void namespace_unlock(void)
 static inline void namespace_lock(void)
 {
 	down_write(&namespace_sem);
+	__acquire_shared(NOFAULT);
 }
 
 enum umount_tree_flags {
@@ -2879,7 +2912,7 @@ static void do_lock_mount(const struct path *path,
 			  struct pinned_mountpoint *res,
 			  bool beneath)
 	__context_unsafe(/* conditional locking */)
-	__acquires(&namespace_sem) /* overapproximation */
+	__acquires(&namespace_sem) __acquires_shared(NOFAULT) /* overapproximation */
 {
 	int err;
 
@@ -2944,7 +2977,7 @@ static void do_lock_mount(const struct path *path,
 }
 
 static void __unlock_mount(struct pinned_mountpoint *m)
-	__releases(&namespace_sem)
+	__releases(&namespace_sem) __releases_shared(NOFAULT)
 {
 	inode_unlock(m->mp->m_dentry->d_inode);
 	read_seqlock_excl(&mount_lock);
@@ -2955,7 +2988,7 @@ static void __unlock_mount(struct pinned_mountpoint *m)
 
 static inline void unlock_mount(struct pinned_mountpoint *m)
 	__context_unsafe(/* conditional unlocking */)
-	__releases(&namespace_sem) /* overapproximation */
+	__releases(&namespace_sem) __releases_shared(NOFAULT) /* overapproximation */
 {
 	if (!IS_ERR(m->parent))
 		__unlock_mount(m);
@@ -2964,7 +2997,7 @@ static inline void unlock_mount(struct pinned_mountpoint *m)
 static void lock_mount_exact(const struct path *path,
 			     struct pinned_mountpoint *mp, bool copy_mount,
 			     unsigned int copy_flags)
-	__acquires(&namespace_sem) /* overapproximation */;
+	__acquires(&namespace_sem) __acquires_shared(NOFAULT) /* overapproximation */;
 
 #define LOCK_MOUNT_MAYBE_BENEATH(mp, path, beneath) \
 	struct pinned_mountpoint mp __cleanup(unlock_mount) = {}; \
@@ -5928,7 +5961,7 @@ static int grab_requested_root(struct mnt_namespace *ns, struct path *root)
 {
 	struct mount *first, *child;
 
-	rwsem_assert_held(&namespace_sem);
+	namespace_assert_held();
 
 	/* We're looking at our own ns, just use get_fs_root. */
 	if (ns == current->nsproxy->mnt_ns) {
@@ -6288,7 +6321,7 @@ static ssize_t do_listmount(struct klistmount *kls, bool reverse)
 	struct mount *r, *first;
 	ssize_t ret;
 
-	rwsem_assert_held(&namespace_sem);
+	namespace_assert_held();
 
 	ret = grab_requested_root(ns, &kls->root);
 	if (ret)

-- 
2.53.0


--6ao2idmidj3vzgzl--

