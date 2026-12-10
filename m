Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A667D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9iWs9+g
Received: by kanga.kvack.org (Postfix)
	id 57E8F6B05E8; Wed,  9 Dec 2026 20:25:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 555EB6B05E9; Wed,  9 Dec 2026 20:25:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4453A6B05EA; Wed,  9 Dec 2026 20:25:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 190B36B05E8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:25:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8291B1C3EFD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:25:50 +0000 (UTC)
X-FDA: 85526331660.07.9036014
Received: from mta0.migadu.com (out-75.mta0.migadu.com [91.218.175.75])
	by imf04.hostedemail.com (Postfix) with ESMTP id 510A14000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:25:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=g9iWs9+g;
	spf=pass (imf04.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.75 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865948;
	b=cN4S5iQf5T1nZ0MqIDce2JnI7d3qhmjUmSrRrSUx/4MhW+9ZII1wrDCQ6YT6eyugQnSfUx
	SpMCuaCwz4dKTpE37QpwbkpE873n58wYaCTXSAdqseI2C+Bpq414KbuiPA/kqylOdFTNA0
	xU7RaTJOBpDJ6l76T3wQJI20U64Drtw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865948;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=uFgq2axWSLR1TgTyJabFJAYPV84rFLHBxvKP6hj9HbU=;
	b=heFDXE4iUHTk+bjMEj/Cz6YukUdGdAwtuvtfooYSo4gPC2yDZBMshk6U+gRWnCf1AsS1HI
	Ev50ITFs86K6EnAQmIrCaoWZqGK2Hz3mlemSTmoQp8MXq5wQ0LRNyIwgxAtwC3DMO17UQ3
	O/nlDbhxzICZCb5jgSKbDkoheTaL/iU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=g9iWs9+g;
	spf=pass (imf04.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.75 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wQvPgksd9Fd7uKwaED8yznbn0LBF09VHdbDM6Zg/9H8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865946; v=1; x=1797470746;
 b=g9iWs9+gXBqXbJnljceQvX3gCW+aGWu3829EwqYc05ffNpF85L5VSNo4SxR1i3XLKfxfBX5a
 8dwWBm0hgypGGZtE3xwDioelYFc27lMsnBQfoP7I/tH2INYtlAo6oylRMxA7aoMM+PNPmKWSypE
 0e6A3pJh7VIViA6LCDOYCkDo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1366833c910e53e4;
	Thu, 10 Dec 2026 01:25:46 +0000
X-Mizu-Trace-ID: 1366833c910e53e4
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Date: Thu, 10 Dec 2026 09:25:31 +0800
Message-Id: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA20g0jrVcSFxj81Ip2STEUov
 bujLr/FeysF3BB0bFZyvCwsTxXdriG5X6YRbLdqSm06dKntWbNz4KkFUYJl9LzMDBkgstehV1B
 NZ4fa+7c9nf+O5fqAlO+Ltu0DItLRe3gAAAA=
X-Change-ID: 20261208-for-selftests-cgroup-ec9ecc4f98fe
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1094;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=wQvPgksd9Fd7uKwaED8yznbn0LBF09VHdbDM6Zg/9H8=;
 b=HKPeXOh3KoV4UqSUun/mrJZOEKPdUB0PIil5Afyjjse86v+Xd2p61k6pmxqlSMztvFjatHXKA
 LN3mR0lp79uAa/q+mG4kO2zaAxlytLopdqnRNaBzVEVEUezICp9DCMX
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspam-User:
X-Rspamd-Queue-Id: 510A14000D
X-Rspamd-Server: rspam03
X-Stat-Signature: kazmfgmnrdo8f49f7mcdzhof5jbxdrzj
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796865948-130468
X-HE-Meta: U2FsdGVkX19PD7nPq+2xNdOhtLuRVrkG7ygfboJEPlNc/7OhCdcXrG4HccDINkgoEnWH6t9TtEBDzOl5mYgK1PiP8wNn7GdC170qRit3hrEMwPNLq2ttHZGpBxEH1wCCsV/0cPfKGrumNzU9Mgt65jsH45ac4FZa2EZhXlXQziB8IM7TtKHJIaQA1+vIoLgWGXYgxO0giFoRF2ZKBvkpSABXmJcJQ3shS3RvFr5HNsCvFjiJ6Ghc9Dv6KQh4Frud/hZYyEmyn8raQtIef5dsoNO1q4yC4kO9PD8eQEqRQhv/QW2KpXLLV57n1S0ZjoG4+IWYflwXKVEUlpGd+4IbJNlQUIpSkGh8SFaFsDhAXnd4iYXPylpeL5eRruGDihCSDuUF7XiprZzykgZOlxX2kRisYp2NHSXUUsDRVCjyWzCmPofX4672Y1yk0IgMRta346YeAJqEj3HfgHDaX51/Ew24wIMsz0st1EahaqVDNhV6qM3/0iYTK879YIcXN1LwpDRogGm/EFWHCFGCgoNVXRp9YZ0N/GO//ZxMNfyM5VEjHoqtx/vCRd6fu+6H9Wf3XyvqD8VbQiygf9bGjr6UhDzSmIYQf6GRo0bDeDuoyfSBj6gM1LHJ44U0SnF53ewhIQH+jdyPtPTRS9S8lCEdQb6yq1BrmTQvnLfhCYW9WOBpz1wUhyfhdhqiUsretWGM9dv39tF+9G+w0mtoitDCWuTRbJ1ZdI1KGNHNloKm8t/a8HYsMzQJevk+gLcM2HTxXsl0MI3GpNAatp0F7DTYDQibYrQwC49UieZSSr7U/aoRVjg3/qROriZ5t+dNX2mIpxnVJvnrQpX5HG5xX0CdDLATM4zQiZMElItuCloKwHGYXq4fgU1Oau6xKeIy4O3saZ1wezUQEUe/Y1v3Zv0VTBFj9M1gNvpDnWKORvM84i5a050THYmUSdI+9xlnuW7Ff5oZITIwMOJ7Pj4wNmi
 cxkFrM98
 GF46Ep83dqXtAYTa9U/LilPDYK0rAWnuoVIqJEyJABZvBUQdTI6fuw7zWNIV7W1F3EN3fCBpttFYUOeJ4X9PlUWqgeUSda/5B2XmL8lkeUv9hZgYIhlAU3ZbCa1wORSpfeUyMYQZadyMcXqWpZuUOGDlbrAFP4e1DiEGhGPJfVQoUNoK9KkfGGINl8xR9mxRAjm/JWkF7CTrhe3rY+ricQXsm75G31LiHxLrddarICsc8YYDG9bLD+2OxfsrSucSfK8NN9u6hEQVp5ZijRwSJdI6QvWmCio4kowUcwGJ2v4uMoEZx1FfzZo2kVHtOAxX9TEc8ekiUkNhUwwOp6OYBXaYmM5FGL3HIPgLcHS5MHSVY5Jb4RSpM6C+4L5AxUihTLXI7KswSiF6kTTwDXn7Qr0tm0Pakn9p1YBlwC6XvvBtS0FBjH53cXfs0fWlQvc+CpTg6/h0jqVeVHWw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes error-handling bugs in test_memcontrol.c. When a
read or a syscall fails, the error is lost and the test reports a
pass, hangs instead of failing, or fails for the wrong reason. No
test expectation is changed.

Patches:
1/4 keep the 50M charge comparisons signed
2/4 stop sending uninitialized stack memory from tcp_server()
3/4 fail when the initial memory.current read fails
4/4 report failure when socket() fails in tcp_client()

---
Hongfu Li (4):
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
      selftests: cgroup: check the initial memory.current read in tcp_client()
      selftests: cgroup: don't report success when socket() fails in tcp_client()

 tools/testing/selftests/cgroup/test_memcontrol.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)
---
base-commit: 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d
change-id: 20261208-for-selftests-cgroup-ec9ecc4f98fe

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>


