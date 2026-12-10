Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79FC2606A68C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWe3p7J9
Received: by kanga.kvack.org (Postfix)
	id 804E76B07FC; Thu, 10 Dec 2026 07:51:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DCEC6B0801; Thu, 10 Dec 2026 07:51:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71AAF6B0803; Thu, 10 Dec 2026 07:51:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 44EC06B07FC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:51:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C4730A81C3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:51:15 +0000 (UTC)
X-FDA: 85528058910.08.86DBAB4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1B129180012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:51:13 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jWe3p7J9;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907074;
	b=fLO0xmQMgaaxAYO1x2bIv2QITdctwchdY1g0fWh1LqrDMqMBJTAa8xM+NTbZizpWN4REFJ
	yaS0uNTfE+UOhj//HdaieWU9MqRoYdv9fH61rr0oIrZZFk/Fi9YDRhLFRgw9H4HmIyFoTm
	eODEl8X79xGgz9RicYFMALMVP3Rahp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=smTxzU76UBRPe3Y9vE3nXhVx0j3f+st0E6ZdJ+n7x7I=;
	b=o4VaoKnemk66Eca0f8VnfRLRF4yag8vZ+uie/G59B9YM92vEyrYITsZrHUQdYDAVgphy+R
	y2XNohxYelqMumOfRlu3aQ6hZ0qtV4DU+3kLL/ImaeK7Xa82muI/K0DQbfBfOzj5cmRSEw
	xL/omqph3uwJYi8tcJkU9GROGI20Qac=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jWe3p7J9;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 33F2840988;
	Thu, 10 Dec 2026 12:51:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183971F00936;
	Thu, 10 Dec 2026 12:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907073;
	bh=smTxzU76UBRPe3Y9vE3nXhVx0j3f+st0E6ZdJ+n7x7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWe3p7J9JiB6slqY4YPRrQqfsbcRYfRl9UhHQoRTyqRmQb3kcons2kPrZulbSBLEN
	 M/mfP6zX0ZLey+4eZ0lZgiS7Tp9+j0CHKVFyTmsAvWpWyrhiKlGDkOLPvXE0xU2AGz
	 9ZWpnyUC2o7/h1GKkbz1NyVDYwyXZtsHzcFtr7dD1IJdNl8tmjHbMwZCQ8vNnB15zu
	 c+L80PdQBIuKUCXNDxUZ1CoskCldALWeE8i4hXImafLqC/XBffIK6dHbVle4H2nKZX
	 BLdFjCXhAaWqfxQMiRrYsi/l7FVaKamgLwoxrVaJJJfltn+4qamkPvPNwu3LbPqVrW
	 dPLMDZxqtJukQ==
Date: Thu, 10 Dec 2026 13:50:55 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>, fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev, 
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	Aleksa Sarai <aleksa@amutable.com>, Alexander Mikhalitsyn <alex@amutable.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Andy Lutomirski <luto@amacapital.net>, Arnd Bergmann <arnd@arndb.de>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ben Segall <bsegall@google.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Hildenbrand <david@kernel.org>, 
	David Howells <dhowells@redhat.com>, David Woodhouse <dwmw2@infradead.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Eric Biggers <ebiggers@kernel.org>, Georgia Garcia <georgia.garcia@canonical.com>, 
	Giuseppe Scrivano <giuseppe@scrivano.org>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Hugh Dickins <hughd@google.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>, Jan Kara <jack@suse.cz>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	John Johansen <john.johansen@canonical.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josef Bacik <josef@toxicpanda.com>, Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, KP Singh <kpsingh@kernel.org>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Lennart Poettering <lennart@poettering.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Matt Bobrowski <matt@bobrowski.net>, 
	Mel Gorman <mgorman@suse.de>, Michal Hocko <mhocko@suse.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>, 
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Peter Zijlstra <peterz@infradead.org>, 
	Randy Dunlap <rdunlap@infradead.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Serge Hallyn <sergeh@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Song Liu <song@kernel.org>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Valentin Schneider <vschneid@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
X-Stat-Signature: fh9dr4w63gu7biojod5p8rj11aagukd4
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1B129180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796907073-194685
X-HE-Meta: U2FsdGVkX1/psWKkBbdZQonrLrg+8p25oRLghmRjGeh6Gy+CRhh7m1atEUPxGCJcPNP+/BvC+lsYVuYhWdRIxnQ0T0Df6vqHDH8JRMw1JBLJ6yocXQJPIH65JPW1qhCGNpacv33PCZTb/apvu0NuM8H5vBOSsWmLnmi3/SX1z23lvuAt0qYbSwsjXUdgx4bfTrfeDeBbCP+7OGPKA3K4aAttosgz3w5WE94o2kWXrXPz8lx0uK3ls9L8Hcar1BtTo3FM8+cj3P21edx10pKSW4u7Lq8oLN5aZzbdlFfw9OIcUI0FnvUvtrlw4++pMxrUBG5YXA5XxIycddsuYH+DJoi6ZUci765FaObfTTgK3iLsMA++yU5pez+DUmSbhzmASbp4Wb7+844lSSLuuvsFBLlsRl2SkbbGTBNPV7o30UqUxOkYiiHXGgp5lizgXPn4/zKtTqF8e8NueIc8A+M9QnW4Lif2rV4z2AuGYWAkm85TA/a/ksMVjLr9O+ubNVeScx0XsfYGg8LVxl1/DfL39OMRhZkzMzsOqMoqbHBFPv0SsmPOljMHilZySItJpnDi8hMeWRurgZkly3OBr667k2H0tQnZPR9/QPTzE+jhiUenqfQcXUAdtj8b4JgrQiapuqANqlg/Nlw3Y2yXBbT1nArDgKhkjEeTWF34y2ht11s3h/jNlIzwR8ch8VnAZd01PduwxMawFmuJJqMGNaHPTYsS1Z0CKvg1TaW/etNISBOn7zJ3rfZC0FquwSouvzNCMa71pY7mMdFG0fffIvFmpdSmkTtXT8NYlhi6PgIdDjoWHOjuC3aFAINTQujvR+yqMZ7yeIV6Y87WsM6cLYv4fdBNa30c+twHnlyNLgiauODHh38lKtYfnJS4sDlTiNJ/RcrMGfUStsYU4UoAq5k6ULzUjdnecD+a8cyGeZlg1Axj8dxcMT4rsgdqhx1ff081be8GjinpG1CU8ouWQoW
 d8wiyCxN
 yOxbT0qhTgWVNUoTg2HHGHxq9X8pXk+EVb5GT/G3dvaT863cJ/tU6GHRMc794hr0q04V1DYEDcPctxFEczQswJAXN7QG25ymr+XW47sA8AJe0U/Rww+3iylZb8BfZ3B4yxI5Uo/pWsYiViKqzjyHcoI71RF5ufQwEoYPwB9piLxBV7mYUuRju9V3I8obglZCPFVwwxFZLsIi5nSEEVFx17fpKaFIMS2Yf9Y13i0gyFcGLqTindpkPUCRXIZGvufYrm824fqS4FgjY2FrJR6J/VpOnPTMsEQm23LYROj5f3SASTvRVJNOb6B0VaUAU8VWrLq+vi8wqqIBoLGP4lYLoPkk/p+cWS4R4dBHB+RP646UMiQ2A+B+Cr58MULqRRzpQ5XqocjpZq5bJabgw8yG6lCBfQihHZ9RLqWWxh+dY0iPn+qzR0G9+B/+Vmu1pMIXtqXSdK85Fcvo0Wtyyas+1VVUONyxu923GbokEueh+VMqTxiI8+PHDZMnrdn14qBUdC5K7RSviOwOlaAmIREpnw1us3A+eMQUl3DLegEATvqN95i1PmkpttT1RfHVhHQ0uu58XW3ZUfTHdOAXeC8xSqiRaz5GT6pGV0TRw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:44:30PM +0200, Jarkko Sakkinen wrote:
> This is a pretty good ending for this season. I think, despite the mayhem,
> it was good that I took this to the end up to this point.

Let's recap:

* this is version 12 in three weeks
* 275 patches and ~55k lines of diff
* sent to 65 people and 12 mailing lists
* under five different names
* of the 310 replies in these threads 142 are yours
* 120 of them answering your own mails
* 146 are from bots and 22 are from humans
* you sent 8 fixup diffs as replies to your own patches within two minutes
* the fixups is a ridiculous cycle of adding and removing the same bug
  between bots:
  - PATH_TARGET_MNTNS goes into AppArmor on Nov 29 and comes out again on Dec 5
  - userns_set_idmap() lets the opener's credentials confer authority from v5 until a fixup to v10 rips it out again
  - v10 and v11 set MNT_LOCKED on every propagated root and get flagged for it
  - v12 only locks source_mnt and gets flagged for leaving the copies unlocked
  - fix Sashiko proposes for v12 is your v11 code

This isn't development. This is spam with no understanding of the
problem space or the semantics involved.

Some other highlights:

* "give it to bot and they can mass patch like hell"
* "Try it with an agent harness"
* "I guess reached singularity, and the rest is recursive self-improvement"

And why is this series stealing everyone's time by talking down other
developers on our mailing list. What's the point of this.

  If someone claims that it was done with tears and sweat, it is fine by
  me, and I believe that.
  
  If someone claims that the quality is actually great and it all makes
  sense, I'd think again about tokenmaxxing, start going to gym and do
  something to recover the cognitive abilities on top of that :-)
  
  I'm also poet of Claude alike Haikus, so let's put the previous
  paragraph into nutshell:
  
  	AI is like a car; but for brains.
  
  Br, Jarkko

What is this?

Some quick points:

* attaching a mount is tied to the caller's own mount namespace or to an
  anonymous one. The caller's mount namespace is authoritative, not
  whoever created the detached tree. That is literally documented in
  attach_recursive_mnt().

  Your series just does the completely opposite without even a basic
  shred of a threat or permission model that makes sense.

  MOVE_MOUNT_T_MNTNS lets a third party attach into somebody else's live
  mount namespace without may_mount() there and MOVE_MOUNT_CLONE copies
  out of the caller's mount namespace without may_mount() there.

  Cross-userns locking only happens on copy and on propagation. Making
  this safe needs a new notion of who owns a tree in:

  * attach_recursive_mnt()
  * in propagation
  * mount_too_revealing().

  at the very least.

* MNT_LOCKED can't express a lock placed by an outsider because umount
  propagation is symmetric among peers. In v12 the tenant creates a
  peer with unshare(CLONE_NEWNS), unmounts its copy there and the
  "locked" mount is gone, while the injector can't unmount its own
  mount at all. Lock every copy like v10 and v11 did and nobody can
  ever unmount any of them.

* The runfd isn't a boundary. The run's user namespace is owned by the
  caller's euid and every operation re-checks ns_capable() against it.
  The fd conveys nothing.

  The state machine gates RUNFD_SHARE_NSFD and CLONE_INTO_RUNFD and
  that's it. Which is pretty useless. move_mount(), NS_SET_IDMAP and
  FSCONFIG_SET_RUNFD all don't care about it. every namespace in a "run"
  stays reachable through /proc/<pid>/ns, nsfs and setns() in every
  state.

* NS_SET_IDMAP only checks the caller and FSCONFIG_SET_RUNFD overwrites
  fc->cred with the binder's credentials. Both drop the opener
  credential rule that map_write() and fs_context use precisely to stop
  passed fds from turning into confused deputies. So glaring security
  bug there.

* "No embryonic task state" isn't true. CLONE_INTO_RUNFD copies the
  manager's mm and fd table into the run and runs manager code there
  until execve(). There's new special sauce cases in copy_creds(),
  copy_fs(), copy_namespaces() and copy_process(). Yuck.

Most of the fluff this provides is already there or doesn't even need a
new uAPI:

- empty mount namespace: CLONE_EMPTY_MNTNS
- build a mount namespace from the outside: detached mounts plus
  open_tree(OPEN_TREE_NAMESPACE) or fsmount(FSMOUNT_NAMESPACE)
- procfs for another pid namespace: pidns=
- enter a set of namespaces: setns() with a pidfd or nsfs fds
- spawn into and kill a group: CLONE_INTO_CGROUP and cgroup.kill
- init's exit status: PIDFD_INFO_EXIT

I'm annoyed tbh because this is borderline unacceptable spamming with
stuff that isn't even remotely thought out. This is only even remotely
acceptable because David did put in some thought when he sent this years
ago where we already said no.

This doesn't address any of the shortcomings that David's version had.
And it has very very limited intuition why the current semantics need
reworking. It doesn't actually increase security. It just adds api
surface. So not acceptable in this form.

And stop brain-storming solutions on-list.

