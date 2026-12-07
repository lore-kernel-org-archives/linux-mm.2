Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 191B7606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=BjoN9q9/
Received: by kanga.kvack.org (Postfix)
	id 1F3496B05B0; Sun,  6 Dec 2026 21:58:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A4256B05B1; Sun,  6 Dec 2026 21:58:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 093076B05B2; Sun,  6 Dec 2026 21:58:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 76F1F6B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:58:34 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E59AF1407E5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:58:33 +0000 (UTC)
X-FDA: 85515678906.12.CA28D73
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	by imf22.hostedemail.com (Postfix) with ESMTP id 347C4C0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:58:32 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b="BjoN9q9/";
	spf=pass (imf22.hostedemail.com: domain of 4504.82.3d7e8000140a459.3d748608a2c8fdadb2c1227ca39885e5@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.3d7e8000140a459.3d748608a2c8fdadb2c1227ca39885e5@email-od.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612312;
	b=rIghCcELkGJnVpVnN14aWFvTMhBuAhZgmwFzxff7YIBtut0+t/ErYWY7j53XZwhUXd2XXn
	O15un8NY4eMQftT4RNjqHaJalOzjWMM4J+0LYPr3Endp+1Lqqne0EoHzwiN6XLaqax9SeZ
	UHGaE/SjVVtkg2+grV+ZkR0+5TXMd5k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612312;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Rp3+uSXmwi0EzMk9YV2JarnlJ83AD/2cki43I3TqvxM=;
	b=rD8yrhmYsq4yFpJZqSd0cM2uKsgKqkNH9hEIcUVnb0TrGWCQipPPSPg58NHBHBtcEUZHuB
	ecapjqZFta+MskBfuydLntKrvDII4bYLMy4j/mMEQ4Hk8foMmUyUnfqePlo319c7epGZ3T
	GGmeaixZ8qbtFMdSXAK7Y/Ir01aMSLM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b="BjoN9q9/";
	spf=pass (imf22.hostedemail.com: domain of 4504.82.3d7e8000140a459.3d748608a2c8fdadb2c1227ca39885e5@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.3d7e8000140a459.3d748608a2c8fdadb2c1227ca39885e5@email-od.com;
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796612312; x=1799204312;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:x-thread-info:subject:to:from:cc:reply-to;
	bh=Rp3+uSXmwi0EzMk9YV2JarnlJ83AD/2cki43I3TqvxM=;
	b=BjoN9q9/mVtEq0IocXWcI+nVzDNsBU8XxajCsgKt9hpsP2yKPMp+2NSuReusqX+JBjFtsD+k3P9842mPjh8xBuUNQEbqyHxy8umT5vM+NI4GIMOm3gNBvl0dA0vGbfieAB9XDQRmopQKjWzBCrQZ0QzTr4B3WRkxwNNHY8uqjIQ=
X-Thread-Info: NDUwNC4xMi4zZDdlODAwMDE0MGE0NTkubGludXgtbW09a3ZhY2sub3Jn
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from LenovoSlim7ProX-1.. (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 224CE2CE00BE;
	Sun,  6 Dec 2026 21:58:30 -0500 (EST)
From: "Nabil S. Alramli" <dev@nalramli.com>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	kees@kernel.org,
	akpm@linux-foundation.org,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	shuah@kernel.org,
	oleg@redhat.com,
	elver@google.com,
	brauner@kernel.org,
	tglx@kernel.org,
	dev@nalramli.com
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN / POSIX_FADV_UNPIN
Date: Sun,  6 Dec 2026 21:58:24 -0500
Message-ID: <20261207025825.1253994-1-dev@nalramli.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 347C4C0007
X-Rspam-User:
X-Stat-Signature: ydu4c6jkhueyuyj6s8b3o347rwmt7oee
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796612312-380551
X-HE-Meta: U2FsdGVkX18Dr0fapi3IUvCFyhfGF/+dLX9Gfez0Vyv3cTO/dlWcpY/nPXWh7QSKBETQyZl/NNCb5CbBRiK+FePR06uALD0ICzY190AozRJrjswe5NnLxpQtM/woe5ZreHgGuvldtUO06KNwnxEpD/5CuQoureyJAtoMbHXDPJxDTxMasnsjzAse+CGhDSa2LyqIZ4/YSK4gQIfky3eJd+9jSbYkg7dSEaDcQW41W51Yd3uNJ54vnWeHbetLSuEsMSH1xWN25tJGwStpIcocGTegnp82TEI+5mZ9jRlXD8GJXV7uD/TbwkLSw4lmbK1vy25tdQg939qWY1z+HCaeBfSfMlVSsh0V6QGkvtNApIHy6P1wnYoiPlLnPY22Q0TmKMfB9B2dsqeZj6DDO3bN26q9GyPqhMqc5zjakqTUaM6XYdnsYCuSkmJu2vsEJi8dZH34UqqK+gVFGffGjNYRc/X9eyCcCXu21hPN4DmNiiyiCszNY4OXMLJ8HJO3ZQ+94MfbUOWKb73bZItIMn1IwCQFnerP5a0hFbgYw66sMLFs5DbUgSSM57hPtFLiN9N+SsKLeKNtwoVrlMxBcS45JNALyVreaiVY1v8znCAE/eaUABGW2I67ofECLfvmNSU3x8aJTcUbe8rPYUsnY9T+h5meZPh26gZWJDQlpEJk+yHd/LealDb1q/hSOx0WjnnpvFKMjmgLK+SCuv0Gbyovy9If9nQoUkHFXUFZnRLU1dZOpx5v72ww1LFICJa43FN7mUOttrpp+AMKts1HLCVYtk1YFI3lFM/VMOHgiaEv8jZ5uGrpry8zN0iAxfViBSQoGN8uYsC1Ft2UynL5ozMOv9izsqAeC9nd7CJkLzbDAUgc0vbgcfX1HBFLmNZv0FM95e+FX/YIElKL/D0mUMWap6Bw1QRXjm+nYDtgDXiIucnxlEyOwYv5krxAjciNZrxexJaSq7+MJrwVLlnpxhY
 BiaK7TZl
 hMdiURRcU2veVbS3FexJ5JzoKouDlx55WAxCRptHnZNGhLBVtZQORLIZKjIO/HxZCPrLMJ7BgNQnDWiyp/Swn9TkBgBqD07R2ZoE5Xl7HlZEx7c6a94BSVR0nHMwTaky9B87faaei/MJViDLQY8bpTFydgMieTdgSCI3HQ4T65LUYFKNdX7IeMTqP/YyFtrBa1f8YlZxASE0GDj5WD6W7BkQ8zcPRmrRfYCzYKI87moMbnwYHAf53D8vbtc03aiWz6qx3T8LPeFgNk8kyzQd7M8aJ+fuSZTxdKE43sfcueDjki8kyLoo16QqoY9Y/jPf0MNr5xe2Q8C3wRMFnyQVrU0q8Vpl9wGmvX1v3m32l7lhDUSMLH4Bkgq7gDrb9tIOpQbYwmiQi4q24bHt1BOa56yosVxjLZYBX5Jc+E7gH5+UJ1+A/G/wlpjUxwpErwcb2kfJPAw4GdC6dnibKgAETEx1VqxvOCJW7zpfNrC9v2uuPK+ZxRnw7c+Foo50oM81QCs8UeZJRm738zKFoloyRo5tW3M4XL0X3Q0WvaG9Zaywm/Xe4kF/gSQFsrgNskRMZ0APhJ+jFH9O9Lsg/DYX179eB98uLnMYOLh7rveCnysCPsuLWHZU3TmAS0zGHYJZAzgQncqlNKhEoKOqP+HZVyB8uskxWS+rCRl8j
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello mm / fs / fadvise experts,

This is a request for comment on a patch that adds two new advices for
fadvise to allow a userspace application to pin certain pages in the cach=
e.

Under memory pressure, the page cache becomes a bottleneck and pages
constantly churn, leading to a major reduction in its benefits. Certain
userspace applications may have some intelligence regarding what pages ar=
e
important, and can help influence the decisions that the kernel makes to
improve performance in such a scenario.

For those situations, I would like to introduce two new advices to be use=
d
with fadvise. With POSIX_FADV_PIN a userspace application can tell the
kernel to permanently keep certain pages in the cache, thus avoiding chur=
n
on those specific pages. This is achieved by incrementing the refcount of
their associated folios. When the application is finished, it will use
POSIX_FADV_UNPIN to decrement the refcount and release the folios. A reco=
rd
of pinned pages is kept in struct task_struct so if a process is killed
before it unpinned the pages, they will be cleaned up automatically.

I included a sleftest to verify the perfromance advantage. The test creat=
es
two sets of files, pins the pages for one set, and leaves the other set
untouched, then performs IO operations continuously on the two sets for a
period of time, and compares the number of operations between the two set=
s.

I executed the test in a qemu virtual machine running this kernel patch
with 1GB of memory, launched as below for example:

```
$ qemu-system-x86_64 \
  -m 1024 \
  -cpu host \
  ...
```

In the VM, we can run the test as follows, and normally, the difference
between the two sets will be minimal:

```
$ ./fadvise_pin \
  --num-threads ${NUM_CPUS} \
  --io-buffer-size $((4*1024*128)) \
  --timeout_s 10 \
  --writer-init-disable \
  --writer-disable \
  --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))

...
 INFO 2026-12-07 01:46:43.272    fadvise_pin.c:961  - regular  \
   writer_ops=3D           0 reader_ops=3D     5630393=20
 INFO 2026-12-07 01:46:43.272    fadvise_pin.c:963  - fadv     \
   writer_ops=3D           0 reader_ops=3D     5667498=20
```

However, once we introduce memory pressure, by using a larger buffer size
for example, then we will find that the pinned set significantly
outperforms the non-pinned set:


```
$ ./fadvise_pin \
  --num-threads ${NUM_CPUS} \
  --io-buffer-size $((4*1024*128)) \
  --timeout_s 10 \
  --writer-init-disable \
  --writer-disable \
  --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))

...
 INFO 2026-12-07 01:48:44.759    fadvise_pin.c:961  - regular  \
   writer_ops=3D           0 reader_ops=3D     1447001=20
 INFO 2026-12-07 01:48:44.759    fadvise_pin.c:963  - fadv     \
   writer_ops=3D           0 reader_ops=3D     3283220=20
```

Is this a valid approach in your opinion? and if it is, what would it tak=
e
to have it incorporated into the main branch?

Nabil S. Alramli (1):
  mm, fs: Implement page cache pinning in fadvise

 include/linux/sched.h                         |   9 +
 include/linux/sched/task.h                    |   5 +
 include/uapi/linux/fadvise.h                  |   3 +
 kernel/fork.c                                 |  69 ++
 mm/fadvise.c                                  |  54 +
 .../trace/beauty/include/uapi/linux/fadvise.h |   3 +
 tools/testing/selftests/mm/Makefile           |   1 +
 tools/testing/selftests/mm/fadvise_pin.c      | 967 ++++++++++++++++++
 8 files changed, 1111 insertions(+)
 create mode 100644 tools/testing/selftests/mm/fadvise_pin.c

--=20
2.43.0


