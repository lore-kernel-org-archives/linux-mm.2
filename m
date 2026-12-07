Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 583F0606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTJMYNU6
Received: by kanga.kvack.org (Postfix)
	id 24AD16B00EF; Mon,  7 Dec 2026 15:58:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FB696B05B0; Mon,  7 Dec 2026 15:58:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EAEB6B05B1; Mon,  7 Dec 2026 15:58:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D45FC6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:16 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6748280450
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:16 +0000 (UTC)
X-FDA: 85518399792.21.2F02808
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 92A4D4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:14 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bTJMYNU6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677094;
	b=3CjGqZl7TQvOcp8DIxagZq5X0m9px7DfX8MsjYojeN7hOPNJgl8EoK8+Deoc2SI9dgGmrB
	okIYc6+jihnLQRcENKdVTnf98N/RLNfhKmANg6dfVmuRdYARmh2jXNk4KCwXD/FbqMlk33
	09Wxl0eenWQxFnOKnvs50b1Nqypx8fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=GHidhCX64pTTGzQBegSSpSSBcs/jAWtXkvHBTOXBqf8=;
	b=db/0nvAuptZMtc5H/YC0F2z5qK/l+wpsPmq61XM9cb3wvJ5RSyJyumuJoop0xfSHR8MiZw
	aUIj3i71HwhOkU+ycjhFnlnD5MzcFjtmesVP4L9JAvx+NqeGcsGu8r9C1J0OIOiilU4x3v
	RCdSHENQKVKlxU6vO1iZMd35lX4hHFE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bTJMYNU6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E1A042A87;
	Mon,  7 Dec 2026 20:58:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C781F00936;
	Mon,  7 Dec 2026 20:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677092;
	bh=GHidhCX64pTTGzQBegSSpSSBcs/jAWtXkvHBTOXBqf8=;
	h=From:Subject:Date:To:Cc;
	b=bTJMYNU6OGdBZhCi9cKeohFYTZH0eU4D4eLAwva2uhounLa/OMRwqPr1YwtDBP2o4
	 +LavJxe9B463Sz6vI5/285Hu3SVdk8jxnKN50PLb200oF4mE9LqmXAHpQCo+Eng1bs
	 GVeIwqkvEHXQ6Hinz+OLpRMpumLJPZObtHFaLARDXxnqANbu1WRSnO8iwpNTvshLvt
	 ubJxR7hMjItj9rq2HXhLpUj6sDsWnNXQhvq1O2vTCv8RZ7fpyE2OEZQZf7dRbWJMXa
	 FZh/OW1+eh3OzAAeJsxOjTbYGEZo7urHelLldCXLksWW+K13Y0eU4UgIJOKRPCju5p
	 IzS0c6pPiN9mA==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC v2 00/21] exec: move sleeping work out of
 exec_update_lock
Date: Mon, 07 Dec 2026 21:57:05 +0100
Message-Id: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOyw6CMBREf4XctSUtDwVXJiZ+gFtDTFsuUCGUt
 IAYwr9L0YUblzOZOTkzWDQKLRy9GQyOyirdriHYeSAr3pZIVL5mCGiwZyyg5KlNTXBCSYYu5z3
 eGy1rcigigZJGIk8YrN/OYKGmjXuD6+UM2ae0g3ig7B3RzQS3SIThraxc5di+Y/s/bN+N3LhSt
 tfmtamObCN/raI/ViMjlGCUpDSMwzQWyalG02Lja1NCtizLG4bXtWT/AAAA
X-Change-ID: 20261120-work-exec-update_lock-7f4bec04bd81
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6180; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SekAvww8iCaEJNG5xWKLdt5fqw9wx42iFoZ/oZatkGI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx26dioj0BUKsJVEN2fMABOj8ur6fSHi2yUFk
 xRtHTP0+jaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdugAKCRCOsFbVPuyx
 LVo3D/wM4kHbXiQlpdtf52SY2ve6/WDeFh9dFPDsIOfI3Os70aWGKGM1HX8BaUYDWNkr/73eEME
 5awhBae78qMtdje0PlxliW4GOVdwlsxGwWzXu/up6tLVk7sfRAdPnThx1wYnE1Dw5bel98x7Lh+
 6/hPDzIG401aqsXa77DZ2w//NPStqEwvnQ573duyFLKoq6TwvmdLGq4qXYY00+WeNpv+i8+aUox
 2nTIGWfoiLKO4RcDahV6H1l3zCVd0CxgwahGzbCRM8uHc2ePIF9rQSxuTJQLV/MmBegmdR2mx7C
 uylqihMbD3/O8DFsuOUCUPzsB95z3rLvabqJchnK4qZCi7aHgLAV9er3eURovCgEpWcZ66FOUq/
 KWWy/J/gHkVvN6hl5S/8Z++25bmBKWQH3ytSfELDz7soKnJMyNmZarzaVf1NvMenl55fC5PWYGn
 KfvzLqWgV31930bcQO1zK0epAzl73aDyislueKr0lD5Ab20dXsLldMJ/swSdS6peFbRxN7endVj
 Z3xz84g3kwp695NDWEXspGHnGFaRdVBsupnQijBGRbSsy6e7Oo8yfjgQJrZBtxhBJdKBBIicjGo
 CA66qoScDBmlexGR6HFRw+QGM8KHNH1sbP0zAn3CALJkRAsrgQzcvnY+59wAopoxpgBQrc1+Mcf
 rPC2i8suOesn3TA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: kwjcdsjnkeos9fig4jcs7cz6opnc6rct
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 92A4D4000E
X-HE-Tag: 1796677094-571653
X-HE-Meta: U2FsdGVkX18ta9FZnIwf5KBp/rx0hiXijOVsHACHtPqqc8HD/IXXSRUirbYPIabTi0AExDk1wtXj2Cuz3LaySF9oHFmHq0r88VPk2N5K6uA7X7XK2Rpc9HFDcO/fkdOel8V1YjbZlIpt5vXA0ORXfMnwRUzCrABW1N7m0zUlpEGGnO2WqT2mYpp0G2+uBiyiiJPivHm9PiVwsyXazqmI0205tbX2VoLxFNit11sLx3feO9/QsGVnLVCjaHkSzTaRuKh70vkw2zl0OtGAJ2FizMEVpjTZc69qozZvDtqFRw1MEopTDZHZbv7utpGDw7U1mVi4GNcypaAKE/icqIrmFWo0X5sLfsb/mUjc/QJ+WvqSjNbI8EgZzwyPD7skMWUrL54tvL1xIbL3v0SkvInDwsk9JaV4QP5iUqoZ9EDpr1W0UW+ETftwvcdhP3GRueUtZBNbs4nJDdFFw9t7p4XGnN7KvNYf6oGVKJVdsn9BboDkqKPzSCu+nhUzExICtDG3O9/1qgPfYhHobinbtiYGT57ooZi+mS02qe46JGYX3u7DUdGoWE+vAMkfl1J8xgi2WSpxpTuPYrBpcNZGJXZpMkpaqHVsjNQfGAHZP06hdlgztYzupc/NGKZ9MtcsPqDVeXZ7gqmafCGC0EfpB7hF14hE1E00qZ8uzejUull4Xkd3z088iJwLt7CaUg43mQkCcTnetGUugE4GOdLwZGVmQQ5k6gT4GitM1CvZLiY8keSpzOvJ2jHJgWuAQo2nbPFnz1V/GOw8AK1HseEFUhr+YViC/JrunDTbEvVoxuJszKHa/IYuMS6jMfOChw6cyff2BSylr7lH02jNftxoY9bo3b4MpFiJbFd3yen016mL5MdgrhcPgyoPgZqEbkLjz0sEg0BkFwaFrtAOMMa+5ug6w4NAK5OPlx6QWIe+zmAdAnhJKMPLxF5rpc5fm5ISYJCis4zkB+ZiROrU+p+M5vG
 1/sUBGyX
 AbU5TZurTSJZTSmrTZy9E5IxJdN78lFEqMMdagK3vPTBoE+i/RPz+tdBGAhmRYnc7QEXFZaUDARqHnjsXPYbmTN0GkpItDj2ZFYs7B+hOMOdBXQFW5811EWWQUDKGhbGgxUcH/WleyG761lILcxfIRXpGx+MGFWIUkxwOcxbZe2Z1o265fWMl1moGrANu1KO3xvkWsrG42TdiPI+E71AVcHkbADiu21pRVR1tTjN0YrNY6yU/pDmahmTfC1gU/FNs+amEvXXetLj8zSJa02bzGHfwnrJ1hO7QXM33hdgpg8fpDgDeXMVkv37k5jMhMpDs1EKKadJSx3mig5tTIYIZbo89EzBluYdpdvD9RbjnnePn7OJFq3oDIFaavkssvsIARPWRenMxC1LkB7Xybe3U1hsLp9oTIqdtMDpXaNBIEsiLqHEgO4zB3l/tNIdZo4Ei0MoUAhQdK9XROc3Pev+/Z+O92XL3KdjlHtCbouSZ4HfvQ3rrO8+7Ycr5FJR4A7ITom4PJ+kNl4GFsUL1Bq+J3g9Q7TGaozObPP5u/CAo+F66yVm0NmIpfiehKnQzexUewB7skacSTtUZXH2RZbHF0q/PEgzLnp1DnpvbPV9RLQu4EyX4ABu1LVuhjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I've been massaging exec quite a bit to move a bunch of stuff around
and get rid of a lot of sleeping work out of that path or at least move
it out from precious locks that are used for access checks.

This is another round I plan to upstream. The gist is that we're relying
on exec_update_lock in a bunch more places now and we've been
willy-nilly moving stuff beneath that lock for a while. That's not
sustainable. We need to clean that up and really only do the absolute
minimum of work under that lock to avoid stalling tasks indefinitely
just because stalls an exec. It's also just good hygiene because it's
getting really hard to understand what that lock really protects.

I've spent some time playing with various patches. Some of them went out
independently. This is another core chunk:

* proc_ns_readlink() copies the link to userspace with the lock held.

* kcmp(KCMP_EPOLL_TFD) copies the epoll slot from userspace with the
  lock of both tasks held and then waits for the epoll mutex which
  epoll_wait() holds across a page fault.

* perf_read() and perf_ioctl() copy to and from userspace with the mutex
  of the perf context held. perf_event_exec() takes that mutex with
  exec_update_lock held.

* SELinux ignores a failing replace_fd() when it revokes inherited files
  during exec.

* A vfork() parent is woken up in exec_mmap() but a child that shares
  its signal table with the parent only gets a private one after that.

* SELinux and AppArmor revalidate the inherited files from the
  bprm_committing_creds hook, i.e., with the lock held.

* Move the time namespace switch out of the lock. It doesn't need it.

* Drop the lock right after the new credentials are committed instead of
  in setup_new_exec().

* Don't take the mmap lock of the old mm in exec_mmap().

* Look up the vma for a link in /proc/<pid>/map_files without
  exec_update_lock held.

While at it, don't take the mmap lock in exit_mm() either. It's the same
leftover. A vfork() child that exits without having exec'ed waits on the
mmap lock of the parent it has just woken up.

* A vfork() parent is woken up before the child has left the mm, in exec
  as well as in exit.

What's left under the lock that can block is the hardware breakpoint
flush in flush_thread(), perf_event_exec(), perf_event_exit_task(), the
allocation in set_cred_ucounts() and a sleepable bpf lsm program on the
bprm_committing_creds hook.

The perf ones still take the mutex of the perf context but perf_read()
and perf_ioctl() don't sleep in a page fault with it held anymore.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Rename the task before security_bprm_revalidate_files() is called so
  that the denial records of the file revalidation keep carrying the
  comm of the new program as requested by Paul.
- Call security_bprm_revalidate_files() after would_dump().
- Allocate the new exec state before the task is renamed.
- Add Peter's rework of PERF_EVENT_IOC_SET_FILTER and rebase the perf
  ioctl patch on top of it.
- Add a patch to call task_vsize() without exec_update_lock held.
- Minor commit message fixes.
- Rebase onto current mainline.
- Link to v1: https://patch.msgid.link/20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org

---
Christian Brauner (20):
      proc: copy namespace link after dropping exec_update_lock
      kcmp: look up epoll target without exec_update_lock held
      perf: copy counter values after dropping ctx->mutex
      perf: copy ioctl arguments without ctx->mutex held
      selinux: close inherited files that can't be replaced
      exec: move unshare_sighand() before exec_mmap()
      selftests/exec: test exec with a task sleeping in a page fault
      selftests/exec: test exec with a shared signal table
      lsm: add security_bprm_revalidate_files()
      bpf: mark bprm_revalidate_files as sleepable
      selinux: revalidate inherited files before taking exec_update_lock
      apparmor: revalidate inherited files before taking exec_update_lock
      exec: drop exec_update_lock after the credentials are committed
      exec: switch time namespace after dropping exec_update_lock
      exec: don't take the mmap lock of the old mm
      exit: don't take the mmap lock in exit_mm()
      proc: look up map_files vma without exec_update_lock held
      proc: call task_vsize() without exec_update_lock held
      vfork: wake up the parent once the child has left the mm
      selftests/exec: test when a vfork() parent is woken up

Peter Zijlstra (1):
      perf: look up address filter files without ctx->mutex held

 fs/exec.c                                        | 160 ++++---
 fs/proc/array.c                                  |  13 +-
 fs/proc/base.c                                   |  68 ++-
 fs/proc/namespaces.c                             |   7 +-
 include/linux/lsm_hook_defs.h                    |   1 +
 include/linux/sched/mm.h                         |   4 +-
 include/linux/security.h                         |   5 +
 kernel/bpf/bpf_lsm.c                             |   1 +
 kernel/events/core.c                             | 257 ++++++-----
 kernel/exit.c                                    |  10 +-
 kernel/fork.c                                    |  24 +-
 kernel/kcmp.c                                    |  72 ++-
 security/apparmor/lsm.c                          |  23 +-
 security/security.c                              |  28 +-
 security/selinux/hooks.c                         |  22 +-
 tools/testing/selftests/exec/.gitignore          |   3 +
 tools/testing/selftests/exec/Makefile            |   6 +
 tools/testing/selftests/exec/config              |   3 +
 tools/testing/selftests/exec/unshare-sighand.c   | 236 ++++++++++
 tools/testing/selftests/exec/update-lock-fault.c | 547 +++++++++++++++++++++++
 tools/testing/selftests/exec/vfork-mm.c          | 363 +++++++++++++++
 21 files changed, 1597 insertions(+), 256 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261120-work-exec-update_lock-7f4bec04bd81


