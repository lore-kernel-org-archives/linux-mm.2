Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F50A606A686
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViNaAk1E
Received: by kanga.kvack.org (Postfix)
	id AB3816B064F; Thu, 17 Dec 2026 21:40:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A64356B0650; Thu, 17 Dec 2026 21:40:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97BD76B0651; Thu, 17 Dec 2026 21:40:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7104E6B064F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:40:42 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1E192A816C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:40:41 +0000 (UTC)
X-FDA: 85555550682.03.4335112
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 83C3520008
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:40:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ViNaAk1E;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797561639;
	b=bOf1bPPykS3VeZ1uOikzGcrKhxNzD3DHUEJ7I0xaZWdA3+J9iF1KbLkofVyiiO3hOlYcVY
	TRhd2Y6yvmONQSXGf10ode3chsFwOpGhIKc5NwblHnLLYy7Kxh33nDsFGftpfL8OfaAvz9
	q+oc03CsKdqFLpxTPYMyDIeha3RqhpI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797561639;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CkGt+YSv73G5uOcdKXTFFNEWnzZZLairjPmbbf2n3jE=;
	b=fgw/XvFXTTRIo1G93nyUC8K8mppBu6HCcjO22482w2oh25e4Hf2w8HIIHYh8K/KkRsh0Zw
	sKJr7A61TSxJG5n840KCPCv0rHgJXY6e+P8e04d++a2/hyAnENUeojd+5iLcc1N0KH/fmz
	/rHTCAFEmDREGHS1wh+DcARzlUsiP9o=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ViNaAk1E;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFF6D40B24;
	Fri, 18 Dec 2026 02:40:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A6A1F000D9;
	Fri, 18 Dec 2026 02:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561638;
	bh=CkGt+YSv73G5uOcdKXTFFNEWnzZZLairjPmbbf2n3jE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViNaAk1EAFxraLsfUxyqGr49pBL5FlQuhpMb+U3RWuIMlop0HQxc+IohvSqiJULxu
	 HWlWkCGvmV0vo5kVgfdq1wHBhq9t+/82lSEYH8TW9EjMObHhq5UbygAuaAR4632zny
	 5zUclJuOq8Xagf+vhFhjiErHKHJmFHHIaA5q7WB+RF6kQ0tt1Xr44cF02YbqCZIA0p
	 zGEY+9CXjBenMev/nymYG30+5hM+EBpDSH7vTD0991KqMauG/n3cHZFMZ04GI32GU9
	 jWXNFFZ8OAvuS3e6lueqmZMmUWVSUtOmiexfk7+6FlX9kiAtZTT9WT2rRAZX3fakgx
	 SvMVADNLbInVg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/4] mm/damon: harden report queue validation, accounting, and tests
Date: Thu, 17 Dec 2026 18:40:31 -0800
Message-ID: <20261218024031.183307-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 83C3520008
X-Stat-Signature: hb95gyt9ipbikr63nn66stesi5qgcasc
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797561639-233439
X-HE-Meta: U2FsdGVkX19BbLrwaDlj1BC44xdxltdzCzxb5DoxtSUliAEROhvfXYPlLiUDgwcq4psERbXpsXki1BnfbSqzzmDK3E8vRkNJphFVVViQTJOTwd9G8S2RsoSs8Lcpy+SVbQg3XiIP2jssD+X0lp0epBC0hnGjOl3XBmeYQ9Tx7YQJmJRU3FPFLNj6ErN9xS+4CM9mQALSARU848FBUOXqeyWSFVTa9H1nRiZfHHbYRC2XxvJtZRGNxVj5XWY6oTqrXOhELIfie4Nd99c20IUxJE/YJ3/21z8lkJaDfQM4VER+VZMrZbVlVvpvNyRP3afXXhfjExQ+CWWNne2nWCFvyqktgtENz3UhrmccZfLUUSNTP5ku4E2djp5aOMDGBUpkyQKdBNZJCYyJAi/Gm9CKKtuqmgmwgyB5obwSz9hcYN1LUW8UDZUgiDudL75k7cwJLmdaYyiKzaznt+3G8Xuz0ZCQ/BtIPhJHM3PLR67YdWTCdT8CnU8zD006iC2fJDhh6vzPDcinEwWAmUg9AYnup9KxCVqLAhZ4i1hmoPc3ziwFrUCkj+YVwVthIURxM0zeKGrzS1HBEWoKuAGWbmf6CXwWB4FTFv9+NrMaR8/9ORCx/L7v1mYLLFbAfDosvsimBSkRMub8HJ/LdEp+vHh2184dDqTweGE9zq21Yn/TC59tKmMqcIsRI8JsVRSyw9vs9sb66AcEwH3cx1LyVvB2U0XVUykSwRQ03ok6Lalvs9HELgfBRCWSYxVg6uCKFMMyvbrVJxjxppxphm9McGBdBmHzF9408i/FLCwvklsa3Us62OlxVvXy3DNerTjOH4OAl9+td+HsnHQVceTNoeI2cIqwvsmixQ46GJdDYy/poQd3q1fMX+VZB+r6Fd1Bagt49jx3xoIAmYGJmrAAsnKjvEQ5Knt9g6dhae0ejjoPg95CH7FGryZ/SQi1k3rkidqx0Exk3WpGUgvmZd3HfHp
 3d8F/YMw
 THIvUCCVVc4KCWCMb19K6t4uL3syCC9TfgRDcXHQMv678A3QrsNW209ahuD32bidVAdi2kMICYTXgE3k9GIeZKrI67f9Ip0bon5xApXtf0Vpb/EeuPMhfDZmCvznMJZAQVfgsc7DGIbS4frxan3zp9XpfeaE2ziPMQxF2jjDb6k1JyZlO96/HPK7XXpRoOP6UKrTU2Ueycl81MuCqJxTCd2J1QtSiltDqKN3Deztf6HG9CNAeKiCmznz9jlHgZMegYqEDXL2Mo3AOEdqtemoIV/8dJKiMG9oBK7dInCb+G0O1bRBPNy5ll/9qLOu480IHVYqdhyI8y1eLJag+uAiZY/Jh8oReYUnpfZEr2Swbwe7yz/fuIy+z9MAx6OZFlXkJtacbJbfGPFKSju+QHVzDtOqsIywPNdBMdxV3aAfcomdfs+i1g5Fgg3sWcjWq6//9xQeLoOWWudX7AeuOXnY88nbJNq9253D8bQ+pq6UmZPppY5M4JQklUI9m09csIOm1tncfklon+4cFF+NCavIhkfXPsg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,

On Thu, 17 Dec 2026 12:58:41 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> DAMON's global report queue currently has three gaps: busy submission
> rejections (-EBUSY) are invisible from user space, empty or inverted
> address ranges are accepted, and there is no KUnit coverage for report
> submission or queue behavior.
> 
> - Patch 1 counts -EBUSY submissions and exposes them owner-read-only
>   (0400) at /sys/kernel/mm/damon/admin/reports/nr_dropped with ABI,
>   usage docs, and sysfs selftest coverage.
> - Patch 2 rejects reports with end <= start with -EINVAL before
>   timestamping or locking (without incrementing nr_dropped) and updates
>   tools/testing/selftests/damon/sysfs.sh for empty, inverted, and valid
>   ranges.
> - Patch 3 is a preparatory refactor for patch 4.  Submission and
>   lookup currently hard-code the global damon_report_queue, so tests
>   of ordering, wraparound, or busy accounting would disturb active
>   producers.  Extract static damon_report_queue_submit() and
>   damon_report_queue_exist() helpers taking an explicit
>   struct damon_report_queue *queue argument, so KUnit can pass a
>   private queue instance.  damon_submit_report() and
>   damon_report_exist() remain wrappers passing &damon_report_queue,
>   so production behavior is unchanged.
> - Patch 4 adds KUnit tests for public range rejection and private-queue
>   timestamp cutoffs, ring-wrap replacement, and -EBUSY drop accounting.

Thank you for these patches!

I'm not very sure if we need patches 1 and 2, though.  Meanwhile, I like the
added test coverages from patches 3 and 4.  I left a few detailed comments for
all patches.


Thanks,
SJ

[...]

