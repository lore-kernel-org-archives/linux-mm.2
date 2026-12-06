Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F14D606A68D
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=MzKLljQ8
Received: by kanga.kvack.org (Postfix)
	id EF8616B05B3; Sat,  5 Dec 2026 20:39:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECE156B05B4; Sat,  5 Dec 2026 20:39:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE3C26B05B7; Sat,  5 Dec 2026 20:39:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9DC646B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:39:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2CBE21C4014
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:37 +0000 (UTC)
X-FDA: 85511851194.05.DBB6DA5
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf11.hostedemail.com (Postfix) with ESMTP id 150EB40008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:34 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=MzKLljQ8;
	spf=pass (imf11.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796521175;
	b=dHFvRaJZAd3jNs4AXNKvxlUDVpBvocgeX2Fl7n7xyGx3fyGLQZwUcOiOq9p7QzbOwcBcyp
	7jMfvgiklpUCt1v5ZZJzZh9M0OArKZeayzDmqmShUWpfoifV74aYfi3yH1hYkBie7LBVSo
	KYXvOYajsDM7vYO/izhv33BAk+sZK9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796521175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=pK6fSUh/bfNCrhVyfI3FmSb0CGQ953mE3YrbZLJq7g0=;
	b=j1edPW0XmFDnPl6J7hzC4YBR2N8SAsP3DJ3UV6XVVzfpkj07sV/ZcT5QwDXInHumLYPPZw
	PaPLRLP6qq9h2WcKNMP4Mgf4JJDDNYlv1ZE/t6ZYHn4YQxUBNme3ltnK2EEFjujbuBgZJm
	6T0TnSJuvS7x+71a+aAYkYlSPuHGoqE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=MzKLljQ8;
	spf=pass (imf11.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:From:Reply-To;
	bh=pK6fSUh/bfNCrhVyfI3FmSb0CGQ953mE3YrbZLJq7g0=; t=1796521174; x=2111881174; 
	b=MzKLljQ88dN98qCslXLBvXAxxv/yx5O+xytouE3Wj3gHfE/PWiJNgMn/Ym6Dr0xLd839ED0Eadl
	6lvXFSSC+bfOlaaODsGG2bcgOvi38AqNMvzXtvmLGfqWbiCj/qlsWQk6KIonr1JagzgfPPCI3KFvo
	nDzp/6Mg4RUgWMZeEaWptW8q9ZFfeSzFN0avkD8V+cacPEeghPGK8KI8r1avn170q9XL79+UdtAsJ
	e1EesxeAxtcv9j26OnWUdLcEUaONwJ964hTG1TbQC1EA/eT6oR8T4vD1HqL1S4qm2FvifmRLyf7LN
	0bWY4e8rW3I+CCor3fSJv4xQg7ITihecoYLQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1Dq-00000002awx-2iV7;
	Sun, 06 Dec 2026 02:39:26 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Subject: [PATCH v9 0/7] sched: Add support for long task name
Date: Sat, 05 Dec 2026 22:39:14 -0300
Message-Id: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23R207DMAwG4FeZck1R7Jx3xXsghJLU2QJbi9pSM
 U17d9Ih6FB2+SvOFzs+s5GGTCPbbs5soDmPue9KcA8bFve+21GT25IZctRcgW6mvju9N4e+271
 2/khNcElI5SlwCazc+hgo5a+r+Pzyk8fP8EZxWpilYp/HqR9O1ydnWOp+dVPpMzS8EREtkvcOC
 J/yzh+yf4z9kS38jDcAyhrABRCYdGhLh1FWgFgBDVgDogDGWRe0JuudqwC5AubeCLIAkKhN0Rr
 eIlSAWgGLdwBVAJW8lcJY9JxXgF4BB7wGdAFaw30KCZyMqgLMLQA1YJZPlAREoLT0VAH2DwAu7
 nRgCxBdKGdlF6j+b+FyuXwDJKnCSYgCAAA=
X-Change-ID: 20260516-tonyk-long_name-b9f345aeb041
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 150EB40008
X-Rspam-User:
X-Stat-Signature: u1jfd3bai5ynbcrp5mbhdax5j6caxurn
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796521174-84899
X-HE-Meta: U2FsdGVkX19Jh4de+xm2v3f+N3WWw500pc/LUhAYA/Gwe8nyuSMCP1GKvIohLHxNF6c7fH9sIdPTAXjB2tMNOnSmeKcs8MalYKnBDX2fK6VYYjrRpvPJFHJ2bHqIxklpU1Y5A3o5We94Y/0/VeRHPVy4+wfFLmtOP6CXY4bVzjUMTnE+BFto4GtMvDcWTRl49J05wNUk50k42x2iMZ/z4hGzjff7fMvyLIOBYz0d0sm8z0jIWiXHV8vZrwXxQsSPI3o9H9B3tFyy/afHbQwJiJDHmsJNzLZidreY92hdjljIQkYghnA/CDZ2nPmQT51S9rFyXJ6KAA2ENX6kZsa0PPs1C7TFVfIOruMd1MlY6J4jmYUkVQq16qW/dElLFdxAadl/1dTl/qLMiEJYnlrQEyelSJcRf2pFEghY1w5s1zyBdabWovfpZ44GcdYmmuj+B8K2rBX9r0VZ8gG0o9qMlTDQpw5nD787lOJ4L+WzHpLaCxYXdaSXn2PI8cCs2Ez2aMVfkYlloRUZh3yhg2uBekB5P0qB47EizyD2VCXpQkATEnrfEXe15Q9Pny2En/Uam/KfoeDDaODHulHCNmec50RPgYuM1k3Wt1XH6DVJ73QJVjSs3IgrLnCafR4PbyUat6oqU2liUkHEsv6ertMcTlHNT8DAbgt8ukgr7tIiBF8v924gU5lOaH8x9B38mDWLNBAkFMKBQlU87MpkAVVe8UpMhGbOTDV+Drnh/mbM6TLnpjJB1JxosXHNMT1znljdS6cG48Hal3jamc14CeI73d/0W63MqOn7PMFLMM/BlKAlCRfgHJrMjpaI/t4v/dvE1mJLAlYls8T9nQZts5IsfKXmsQo74UE1oeB5couXzj7sPKCJkAar0jd/uQpwnAEqjPVBK+FnMA0qOEP4l1w/rKXxglsquTfPQvEAFrL320nO490qxhlf+RbYTR2lnI/ktDLaN0+pRQANaEmRB4k
 otpwAEu2
 FxG3ek9dOlhJXhXa5cDrI2LSpygVNwsqXNcvPO3uYGpTlNYn6zaT6ffVTP4SXuGQdQAVQK+6vRoJpBHSTBn7wv1q2kLFLyeV9yNsBtn10jVZbmiomAp4/hbjzCT/f5/6Lk8RHmi3IgsM86d8Qz3XiWn2MlimAyErpf9w8w7ot6cYghrxNeOjg9sfhKxfsPUBqGCih4UZ/v6amotb/YyTyDQJRIx13ZE4ZdLEdFgoloYKDa2c0qxCItWhG9OULFpAkrob9lnOrwR4VXnlqAttVPvYc2ITeCvX3VzHhESHEZd44tlDLec+EApK7GlREHbnx9sA5d9/5soqDTRpNAJaE6kYeAajhjCafvpUUrTSz4GlVNZVU63RinAC2Xqp1JyhhZ6jj+dqCKt0wV63FFSn8mNtbdH+Tb5VV1wNjOdaP8ovfMQ8HOruoyHapVveBDH/moih3oz/lvx2/07RwbNc6467lAy6WAionbSBOc9UWP81YoYteWeydMLZCHVNJOHxfXrTj1UiiFeD+j/3dDdiG8YF6PnCZcwRDA7AB1l+3W2SyhC6K3HhfMcka6bhfD0yL6wE3LA+05jIrpGMM6ieuprPTXFA/h0uipyIC79tkNMzn4IdyZwLubqD4Vfl4wcopPDPZNYQ3Nni9SfFG6LWLlOx6PZ854QVhX0d3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Use case

When debugging and tracing complex programs with hundreds of threads, 16 bytes
long thread names are not enough anymore. cmd_line can show a lot of
characters, but it's not affected by pthread_setname_np() or
prctl(PR_SET_NAME), so let's give the same love kthreads got with commit
6b59808bfe48 ("workqueue: Show the latest workqueue name in 
/proc/PID/{comm,stat,status}"). This patchset creates a new
PR_{SET,GET}_EXT_NAME that supports 64 bytes long names.

It also introduces a new function copy_task_comm() that ensures that the string
is always NUL-terminated despite of mismatching sizes of buffers. We can't just
use strscpy() because it proved to give some overhead [0] in tracing.

* Patchset

Patch 1, 2 and 3 do some prep work in order to avoid buffer overflows around
the kernel, now that current->comm is bigger. It also make sure that if
the destination buffer is smaller than TASK_COMM_EXT_LEN, it will
be NUL-terminated.

Patch 4 adds a KUnit for the new function copy_task_comm()

Patch 5 sets current->comm length to TASK_COMM_EXT_LEN and take care of
making sure that current userspace APIs gets only TASK_COMM_LEN.

Patch 6 creates new prctl() to set and get all the TASK_COMM_EXT_LEN bytes.

Patch 7 adapts the existing selftest for this new interface.

* Testing

selftests/prctl/set-process-name.c survives this patchset, and it was extended
to the new interface. KUnit test was modified to support copy_task_comm().

I ran the same benchmark as at [0], and no significant change was found.

* Changes

Changes in v9:
- Added preparatory commit to deal with parts with the code that depends on the
assumption that comm is sized as TASK_COMM_LEN.
- One corner case of this are strncmp() can could fail if one side of the
compare was copy[TASK_COMM_LEN] while current->comm[TASK_COMM_EXT_LEN]. To help
with that, I capped strncmp() to TASK_COMM_LEN - 1
- Fixed prctl() check for unused arg3, arg4 and arg5.
- Link to v8: https://patch.msgid.link/20261030-tonyk-long_name-v8-0-c9b030332254@igalia.com

Changes in v8:
- Rebased on top of 7.4 and collected tags
- Added a explanation about out of bounds read at patch 4/6.
- Link to v7: https://patch.msgid.link/20260911-tonyk-long_name-v7-0-34e1ee1564ae@igalia.com

Changes in v7:
- Fixed build errors (for good): bpf test and security/smack
- Link to v6: https://patch.msgid.link/20260910-tonyk-long_name-v6-0-d70afbf194c5@igalia.com

Since v6:
- Fix build error in security/
- Fix size of comm buffer for i915 and blktrace
- Fix KUnit test logic
- Link to v5: https://patch.msgid.link/20260827-tonyk-long_name-v5-0-5fa843782a00@igalia.com

Since v4:
- Remove copy_task_comm() calls for structs other than struct task_struct
- copy_task_comm(): Add checks for len > TASK_COMM_LEN and len < 0
- Link to v4: https://patch.msgid.link/20260717-tonyk-long_name-v4-0-1fedfc870d21@igalia.com

Since v3:
 - Simplify Get rid of get_task_comm() commit
 - Simplify copy_task_comm(): just do a memcpy + NUL char at the end
 - Link to v3: https://patch.msgid.link/20260612-tonyk-long_name-v3-0-7989b66e8a99@igalia.com

Since v2:
 - Add a custom function copy_task_comm() that uses memcpy when possible and
 fallback to strscpy(). It always ensures that the string in NUL-terminated
 - Add KUnit test for the new function
 - Link to v2: https://patch.msgid.link/20260524-tonyk-long_name-v2-0-332f6bd041c4@igalia.com

Since v1:
 - Replace new strtostr() with strscpy()
 - Don't replace memcpy in tools/
 - Link to v1: https://patch.msgid.link/20260517-tonyk-long_name-v1-0-3c282eaa91e2@igalia.com

[0] https://lore.kernel.org/lkml/20260526190625.3f4aca0a@gandalf.local.home/

---
André Almeida (7):
      treewide: Get rid of get_task_comm()
      treewide: Replace memcpy(..., current->comm) with copy_task_comm()
      treewide: Prepare for expanding comm length
      lib/string_kunit: Add test for copy_task_comm()
      sched: Extend task command name with TASK_COMM_EXT_LEN
      prctl: Add support for long user thread names
      selftests: prctl: Add test for long thread names

 drivers/block/drbd/drbd_main.c                     |  2 +-
 drivers/connector/cn_proc.c                        |  2 +-
 drivers/dma-buf/sw_sync.c                          |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |  6 +--
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c    |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c       |  2 +-
 .../gpu/drm/i915/display/intel_display_driver.c    |  4 +-
 drivers/gpu/drm/i915/gem/i915_gem_context.c        |  4 +-
 drivers/gpu/drm/lima/lima_ctx.c                    |  2 +-
 drivers/gpu/drm/nouveau/nouveau_chan.c             |  2 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c              |  2 +-
 drivers/gpu/drm/panfrost/panfrost_gem.c            |  2 +-
 drivers/gpu/drm/panthor/panthor_gem.c              |  2 +-
 drivers/gpu/drm/panthor/panthor_sched.c            |  2 +-
 drivers/gpu/drm/tests/drm_framebuffer_test.c       |  2 +-
 drivers/gpu/drm/virtio/virtgpu_ioctl.c             |  2 +-
 drivers/hwtracing/stm/core.c                       |  2 +-
 drivers/tty/tty_audit.c                            |  2 +-
 fs/binfmt_elf.c                                    |  2 +-
 fs/binfmt_elf_fdpic.c                              |  2 +-
 fs/proc/array.c                                    |  2 +-
 include/linux/coredump.h                           |  2 +-
 include/linux/sched.h                              | 33 ++++++-------
 include/linux/tracepoint.h                         |  4 +-
 include/trace/events/block.h                       | 10 ++--
 include/trace/events/coredump.h                    |  2 +-
 include/trace/events/f2fs.h                        |  4 +-
 include/trace/events/oom.h                         |  2 +-
 include/trace/events/osnoise.h                     |  2 +-
 include/trace/events/sched.h                       | 10 ++--
 include/trace/events/signal.h                      |  2 +-
 include/trace/events/task.h                        |  4 +-
 include/uapi/linux/prctl.h                         |  5 ++
 kernel/audit.c                                     |  6 ++-
 kernel/auditsc.c                                   |  6 ++-
 kernel/printk/printk.c                             |  2 +-
 kernel/sys.c                                       | 27 ++++++++--
 kernel/trace/blktrace.c                            |  6 ++-
 kernel/trace/trace_events_filter.c                 |  2 +-
 lib/tests/string_kunit.c                           | 38 +++++++++++++++
 net/bluetooth/hci_sock.c                           |  2 +-
 net/ipv6/ndisc.c                                   |  2 +-
 net/netfilter/nf_tables_api.c                      |  4 +-
 security/integrity/integrity_audit.c               |  3 +-
 security/ipe/audit.c                               |  3 +-
 security/landlock/domain.c                         |  2 +-
 security/lsm_audit.c                               |  7 +--
 security/smack/smack_access.c                      |  4 +-
 security/smack/smack_lsm.c                         |  4 +-
 .../selftests/bpf/test_kmods/bpf_testmod-events.h  |  2 +-
 tools/testing/selftests/prctl/set-process-name.c   | 57 +++++++++++++++++++---
 54 files changed, 214 insertions(+), 101 deletions(-)
---
base-commit: 1f9c740f15dae336d5dea23faf51e451e7e9f55b
change-id: 20260516-tonyk-long_name-b9f345aeb041

Best regards,
--  
André Almeida <andrealmeid@igalia.com>


