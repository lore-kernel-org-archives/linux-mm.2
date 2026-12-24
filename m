Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCF41606A33D
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e38VXRr/
Received: by kanga.kvack.org (Postfix)
	id 63C406B00EF; Thu, 24 Dec 2026 17:29:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ED2C6B05B0; Thu, 24 Dec 2026 17:29:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 503146B05B2; Thu, 24 Dec 2026 17:29:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2D3786B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:29:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8388AA0CC8
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
X-FDA: 85580319888.29.C6705D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0466B40004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e38VXRr/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798151383;
	b=NulUwSRg5jTK8z3Po91Z6vyvj1nsn/qSg9lOgLz2pO9WuhsjvNqHxS56G+o4KNQdLYj/ER
	JoZl9rOdzfM7oEJw0a3pZwmyyrAM6HzQbhJi7pRBYX8aWjSdGrr5SdQaLN42WY8Th3dgHG
	opQYyssZCudea2pHJC9X9r/exjfLz+E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798151383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5JMGGEcM5aDgDdgOq3kq+eGnKn6sHcsZqo2jgZZiCiw=;
	b=RxGhrZj+ZtgP4p2nf6Yb62JeNdZXyl+SxOxSb+Hm+3Eywuya/n5/oJntxE8XO4DCYC1kFI
	Hc29loqH6TcwBuqNQJJJ/AMhalqFkASYWDwM80KQlZOeNuoXzO+IN9/yjkTJnRGVI6YJUB
	71Js2Qz1fgRF1dfBHR40ONePUyLAmIE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e38VXRr/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70F1A439A2;
	Thu, 24 Dec 2026 22:29:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9C11F000DA;
	Thu, 24 Dec 2026 22:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151381;
	bh=5JMGGEcM5aDgDdgOq3kq+eGnKn6sHcsZqo2jgZZiCiw=;
	h=From:To:Cc:Subject:Date;
	b=e38VXRr/xJG7XZv8pvntOe/LbHVoDXtJiYR2qkwCEBZ9TyfbR0SdWqSCA/qn/f7IL
	 s7opvpcWOUPgxzUgQaF71O4B6J0N5wlYkRBekMqSRgW90MzjVJXjPTHlqEl6ICksjV
	 fqEqQ8ip+hRdrVIs8jmKYma1AZugExYLHE6mXsx7N8XhBAqtck3kx58Z0vyfNvSazW
	 8mwWpKO5K+r3tB8hiJhBaWNknzeUvZ0S4nt2tcvMO8EHFoQPHaTUtJ113AwV3JUOtY
	 28xCyhZkXy9ZkgdepjhVvcHI1FACTzSrvHTmJI4Pm+o+aznjg+XanZRiPpEgh49byc
	 XMABxeOiuA8iQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 0/3] kho: fix FDT property access and stale handover data
Date: Thu, 24 Dec 2026 17:29:35 -0500
Message-ID: <20261224222938.811248-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: r68rpbkjs1hgwkerypamaj5ebrurycma
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0466B40004
X-Rspamd-Server: rspam07
X-HE-Tag: 1798151382-951498
X-HE-Meta: U2FsdGVkX1+VQttwMnb8kLnY3xRh9qiwGH63sn1wvlUtha+9mEVH0DJ/8I2IKqWwa9jiQB+GqnlEEj34ULlXUoOfEACm1SC7YkQUqY0/dhG3yK6pHFWZTZRP/1M84dfATm95/Sdgl4Hi2FQ9vDeaE2Ieas78nYuU9X8VwwB3K71k2U+Jglv2ShX+pO/FFyWSoe0YYY78vrQ6CEGs6wa8dY+yXPhf5HJgb61KTwH78edH5HcdpWiBZchrwRpYFAvdG0uUbwjB/+fdDM/x7xS40drmxpKAzeVwGm1/tBeRtVlTjpNL8+M/KvmfMQrPuLIC4gW4a03db9tlABx5wmuUyXJzcVoOIwjTIYGXNjnvPULfuvEF3w22+CQJ5GuYM0kxCxKHJxLIpXM0SxGgjslH9EflaqdYx3aBPFvgRN16L+4I3FZ4wmCkFqF9urvLZhW6PUe5OshH2/9a11jGFXc5Qs1/3VZMe5z/x4ZbRpG+hamG2mbfNLnGlTcPMJXlu6tfAgLSLRcoMkJ/cyxG7b9yvNjL/UAstoxkm3H54AtwhlVuS39+gLMyKp1FeAkcMtwBbzIS6+z+pDwRnMqCVw2G02lDe5PZYvAug3NkMagV21RkraXDsGjrlLNlFdJRCyOzUxhCZTz/VktU2HJU28XQVsqnVGDMO3zBDle8YOiNHMHOWmrSTYgcFfkN9+o0f2WBAWBfxW2bq+sPHAgke0dBK5XPi9hTdy/PffgRkOJ5Pz3UBz/0h72Kb3zofq1xMphiUb7oBWP4Uay+hHoI7cvY/3X+7kfFjB/ZstWJaTQxrVb8EsVEGUAUsR738YeYihDgk7TmjpSQJoDvZKkRhXnXApMJYtLT8xHmC726vJ9Vn9PJoDn1gvXh6n3V3TRu4Q0NIKipbKIOEObFb2opgsjs1ZFQByorT2vWpVv9Vl3MaOYqc3Q9KaWPwAfCZyN6dXJzgub0K3Bayl1U4XxjzW3
 wR4PE8Qh
 C2C6q35+JRgymivVCdu3WhYkDFx8LEmLjxucwrT8Cqtev+NHsnoSw03U1ZX4nhbTWJa+GS34DNFOAFdq2uQMUsW7DQHm0HansEAMONQjQ4JbEIlH5KIRLbAWAc3bs7/SgedUUsPsJ5bqPD2GtA13r05lUylqrfd9GAoTdj8sjXp/Ae9tBHE5cb0+VzpSVi2m7pqeapCwWRnt+JMbXK6GYkqgcNS0aX/9BFWB1fw7nbWuXiBgDi9Dwmh3tyY0gtCuGwFjr/A/jpRllKP/1mG0dQu7PhbyzWvi+fMHUXwlyaR7yga8ZufCqq0ybO0o7HoIo80iAsQRlg2PiS/nOhWy0Owny6MXGbiKYWgcZW6HatnezNE1IADBmk1Wfo87Bsauf7m2RqpEthKggldyNz8/7cZjRl2vFQQ8n5dVPrFZacMAP62rsvOtlZkBafA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A couple more fixes from working on kho-ro series...

FDT properties need only be four-byte aligned. With
CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
showed up in memblock. The first two patches use get_unaligned() for
these reads.

The last patch fixes a separate issue with successive kexecs. A
kernel built without kho support can reuse the memory described by
inherited /chosen properties, then pass those properties to the next
kernel. Remove the stale properties when copying the device tree,
even when the current kernel cannot provide a new handover.

The x86-64 QEMU tests covered kexec with and without reserve_mem=.
Host tests using libfdt also checked that the outgoing device tree
drops stale properties with kho both enabled and disabled.

No need to backport these to stable, so no Fixes.

Pasha Tatashin (3):
  kho: read 64-bit subtree properties with get_unaligned()
  mm/memblock: use get_unaligned() for kho memory reservations
  of: kexec: remove stale kho properties even without kho support

 drivers/of/kexec.c           |  4 +---
 kernel/liveupdate/kho_core.c |  6 +++---
 mm/memblock.c                | 16 ++++++++++------
 3 files changed, 14 insertions(+), 12 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d

