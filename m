Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53666606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIgOhDIM
Received: by kanga.kvack.org (Postfix)
	id 537776B05B2; Tue, 22 Dec 2026 20:19:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E7CA6B05B5; Tue, 22 Dec 2026 20:19:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FDF16B05B6; Tue, 22 Dec 2026 20:19:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 240916B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:19:01 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7DF8C1C2554
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:19:00 +0000 (UTC)
X-FDA: 85573488840.12.C38444A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E1EA51C0012
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:18:58 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NIgOhDIM;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797988739;
	b=G3sgvNxPrHnIphh5TT3HXXkLqeOQKMZ8rhK25Jzv6xK0v1o/7z1+bS1f9VN1S3TOTeUS0H
	etECeQyYXtpXnq0rPgeyVuXboPC+IHjrIR3YadxqmA3d2o1eP8WvbIRQWQfuPwmuNWhz4r
	1HHZSnRgg2dKKQo+J0sRq/Z70ahZChI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797988739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vuNzqaLK7L8hfqgAiC8W7skuguTaKyYEswST8AInlbA=;
	b=pHMsRx+H+bn1unpZQmWqnOS1uBuSkdXEa23h2+lqDVe2ZzRdtzsjlbrRROZPSBt5Q3rhiO
	Ec2TsL3x6qrI3nranmMcC9or2rITz6KeFct7J5Zod32YBuM6BubUnSMN0z5ZvvZLBEYJvt
	CTm26uZOPwjlrIu0NnqrZiamp1HSsjQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NIgOhDIM;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 193CD43967;
	Wed, 23 Dec 2026 01:18:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07651F000D9;
	Wed, 23 Dec 2026 01:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988738;
	bh=vuNzqaLK7L8hfqgAiC8W7skuguTaKyYEswST8AInlbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NIgOhDIManVbC1VY9nC5f0GFzbCSPYJUEonxxz6PAzCF1fHK/ZrTWOUo2/NNejzzh
	 LtvcIyR4bcdtlpNMYRr5XBAfIBkHa1/9iVX2Pap9Kqwdf0YicOtHG+piMf39C7hneN
	 SNZyrMrVuVDjgxAnfa+ByEez0Iz31Iy+Pj+bLzX97YQn4RLTZ6Z5xgWQe3V3fHrmHw
	 TpC9lMVR1w1WV9eVXuRlWoQ/VxIHZ5+16fL8fasIgYuVqiiHH319F0YXB1NU729yAm
	 YkhCkdbc4raEHIhxmJ4Ic2GUixTlV0gVM5LWnTzcrViYbaz9J3m0jcIWGnOD8F/6yW
	 REhnyd6rYa0OA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Tue, 22 Dec 2026 17:18:35 -0800
Message-ID: <20261223011835.49497-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223002607.99164-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1cqnkfeh394s5h13uhct5kx41u38dsc4
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E1EA51C0012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797988738-123102
X-HE-Meta: U2FsdGVkX19XpfvRTlpnDJImW1GG9F9buMyUiB+64UEq4bWKLEt8vus1manRdrPCwFG1G5BvmfkVvt70mqTuzSoILQnBWTRqdRbvM6+Kh9nj7PnxZedRjWgrXZ8QlVwuMyHkyIXE3wCzdwQZbU3ZiuNGzP82Y73Ls/cIt5YZBWaLd1cFRsPp5bjJR9h+CtWtw5OKLx7bi4a9CQN99gK4lH8tATsvs25s1gNEn8GriZovZiS088BrO4zmnukmmFipiKBHEH7/W08pF4er/WO4DMsCLcWjlVM0D3Rmc7Q1nj8LH1xMTq2tQb+Qwguiib4i4DtiVe6gpurzs/VoWyHQoFkkfMXO2A7c7I/ziDSmm5UpKZkm1/GYIIAA2QNBxmWSHF1An3dIoazhTxA4IwNOi3Oj17wPBjpZR3KYMUw0ApliIEKgxEnxkYRDsvJPZSk86Q/IyV5Bi7zuXBo2Ojg8sM17xBaHOKlNHlVLPN53KzYo/OZocBrJELgoTsrNBb3sw9Pftzt/wTOf9fwvXFfZYO2Xf4+JK/KNEx/QyuFbFa471C4xz9JIQuc4ZwXW0tMwIS7D4UDn6g8+OtaINrkEKxU+7otcRduSH2/Ly1rUaDgyE8OZ0PI2wSUlmrgd1QVpQiV8qwKxHkiyORncjh/H8wGX5/bX/voQ2qND9w0MOrwhacm3c3PaYTK6SL5fdzSTYP42AQFFUtjFWj5tR9VeV6CI9/lXfiaAejuSkwB8uNmwkbYmSWL60Qb8a6Xj0o2hQVbLwGbjC6MWNi1Qcu3DW3pldD8he8zhXs6iCcDY+xn5OjxQ2b4nhAoHRs3/xcfbGbUbVzGAR6Z27xuakzn0voK67KvZ7SswR8NZh+iiAM5cIuRns96cADLKOq1ZEYR2/GGHXiMXQs1jps1v3L31+jBa9bIsozyqMFKSXIoBEMcHIGnNX7d8MGhb3mLCy4Mc9mBihadtHgYeQuOriy3
 mNjDvAzZ
 bWOort93tGT0Uclmkpn0vIAmZBgK6PcJF+/7wJ96QwuPEwYY7Kv6KnHKbTBKynnjVLbIZfHxKrml1DJhhpeQ0R81ll+6ZBIRYpHGIOmaMCjZ9fV23F9uxstS3oyabZjDEWmVofiqg1Bd8TNSNuxikbXzC7m2timv1NFFJVGao3hBEcNwYj5HS8RO1j7S6eQOKqPkdZnveT7g5cK6T9TcrxQoP4mo5I+WX6PFMvYSbQMQWTDW5iSF6TFSjBdzCoC65KsprDFA9XWC/wudoqXz/m5lsYYKeIY6tqtFiZwpmYIaZ7+IjfXivHRVLJaVoHVWhN8cls35dif0svKtQB5L0IWNjXTXt8hjn5LQpkWBXpsPLiYdNCw3MJKhH9Si0iK5u1rphO2szk6td+/54Kb9yCl94nx9i8koCnXQ2kzFgkOtQyDPUc+uDGShjyAr2uU1/e/WZcjAtBtDYqrMZ30OjNApd5PIk+YIPoJ4QSytbXIzEEN4N4bLldS1CcyLzEQ6S2RDlZKbrRn888bxl8gTOQLddR5BF/8culLDpNxzQ3AK+oSoevHwq6iGueb+sA1iCl3gIUkKpABaFBuk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 16:26:07 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:
> 
> > From the next time, please don't bump version number based on something that
> > not posted.  Also don't mention unposted things at all.
> >
> > From the next time, please do following, too.
> >
> > - Post a new version as a new thread, instead of a reply to the previous
> >   version thread.
> > - Add full changelog for whole versions.
> 
> Thanks, SJ. Sorry for the versioning and threading mistakes. I'll
> follow the posting process you outlined and verify both patches on
> mm-new before reposting.

No worries, I understand it can be confusing sometimes, since some subsystems
like DAMON has their own rules.  Thank you for accepting my humble suggestions.
I will also try to make this more clearly documented.


Thanks,
SJ

[...]

