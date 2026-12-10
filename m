Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 162DD606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9Hp3xbb
Received: by kanga.kvack.org (Postfix)
	id C38546B0667; Wed,  9 Dec 2026 22:12:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE8AF6B0669; Wed,  9 Dec 2026 22:12:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B00226B066A; Wed,  9 Dec 2026 22:12:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8FDC96B0667
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:12:39 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0DD741405E7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:12:39 +0000 (UTC)
X-FDA: 85526600838.22.51DE60D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 730804000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:12:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S9Hp3xbb;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872357;
	b=j33oAJDh17EVxpDKpIj0Ya3YkoVHhlXwkiFNVEUJo9NqDHVfQtoDvYLziuF5rLADOsdDGr
	efjxm0p99nPSJBUn1ar0kJS0JrFreTuGeG1bUPpMeEohEoQc+RURU4iqxli0Q6tJtU85Ry
	4AVl2FFUSJEJSAJ1dPwLktJrxiGxqaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FyZlhAEuRIMhWm8bvVo0CnEYIuUulpIHFMO6V3gszQA=;
	b=RyNX9ysiGd4MVcqIP7JDDPNdbrEW1CO8nXP0k1sJiFi4vka0FfXlWZmpTVcNVNf+Age5AC
	JoGh5E7IBNq6NhxxULhzeQnOcTE3czvC4sspqxEZUBrNrZC2MN87DbIOEjSMKWEiM2c80E
	JuijBrd8jIOxoPEP/UG9biuaUd07Z0w=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S9Hp3xbb;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E17A60CBD;
	Thu, 10 Dec 2026 03:12:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCD81F0092B;
	Thu, 10 Dec 2026 03:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872356;
	bh=FyZlhAEuRIMhWm8bvVo0CnEYIuUulpIHFMO6V3gszQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S9Hp3xbb1KQGQ/M69dWfVL1MoSI+QPjRUOq/pmJmjm63pAEnHb24Fuc8soOpy97mj
	 Jtaj3qZt2rz9OhOl76+rmHJT0NlgI06MYnrOMnV9xyJ0C257oQk4jBKS6A2XBvQSz+
	 OZHnSCbexU8IvYMjXmWjRWPI6Uz+ZBzKdLKpOm/UKZ3IjOTPRS8X15SutUF5vhyJV9
	 ao+rhCUQ0jKsSYT9++TNUA89GTmWXRMzO+hoQH3usAqXVoUn7XdNC3dU0i77W2+nqz
	 RUcCWQCN5pul9TB18qfhd001xIy9x6zXPcDEuhZC4Bv7BRosJxb1sEb5geMFS0wB4z
	 vpIGhHjoa5how==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Wed,  9 Dec 2026 19:12:28 -0800
Message-ID: <20261210031229.95212-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 730804000D
X-Rspam-User:
X-Stat-Signature: mzkziazcud5gwgemocyd5dx7tjncmsit
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872357-233622
X-HE-Meta: U2FsdGVkX18JzuZZRk92gkqUxwB8jb2bCgedYUFIgMmb4hZf7r4M3CBcHeW0rybiqbR6Oq5fCQu96nB5hSYM6Tp5lh78318KuSOwwRc3RN3UHYiTEzRvopgPmx096zVlMfcaAr9RI2pm0+u3Ubjsqx94Q339MYMQSofTuSyxoJ2dukRU7A29LVTKm8Fbsy2/4ntJqR6f+0tOswIoD7aDoIzfXJnWhV+L3Ji5j11knYEVc9s0bbuCgo6KGRvO4xIJd9dKdCr5eZSN7+wDeio0j4jg6ZH0p10QEcCioerkrvCDMIaGuwxeUim/fQAJimTQimZbtWc9IquMMtWGfrPn7D/lMbKotP9BFI3toQolXCtxqtpvX5e6aVNO6p16fRWCyYkVTU/9wYVQTB5qB8VVn0QrSQifbUY7kyfgOpV3VRZZhHothDNFYt9rOLtLoycgO0zHJibX3iq6itCA4iZO1BRo45qKAzp6Rl3E5M0gmaN4luQV3NwUQr6/bAtitZbd5pv8G0QhYFUUg2zkgaQM1gJ7LJLkoWgNxaNOFFZ70I1e/U6zah/8pz+Y2e7gwFLOYA8XSCIFwpyWofX72vZqvflyK9pEQ5Ob3/MdXiY9q38oEwGdrZR8t/wkcReMhp6aQ9p5gUX731yxUToMwtvQx7eb4mQ4voHOP0ElrPKsmG8Avp22/ztbou+L594oGUMA75bRhLoaVDuD9S4Ej878VTpkGF215GrpWRV9zQuaDlhJEeoaF9AR1O6Nd0SMBaOsTF4D0TxiEf7EIVHzrDWIQPMLIGA6sP979iDJImF6pqxeRYd4AGsk1ZeKyOEhG5X1jIBrJ1SOszgR/0D7VL1sXbEDR7f/zkm4C+gEbmImAF7ZVuPrd9+B31E37RLQO02r14XQM+09QWB3Lb2JAv6MCgPg17ULXzxdy+njf8VUiXHTpxfCO4bWv6reMqJGHccpVGaQwXXPSOljrVmOXAi
 MV5VExBC
 Y5uURO49rNK50ccXTsmeof4jYqr0LNnhxKWDOfIA1HlcLFw7rPWBvXO/CedEuSDd62Amy0hwLOzAMBKYnuo6QHkL2OqvaYZGBOJ4InJkEOPdykvVb1Gz5FT9xKCN9Mu45iGPebXBV4LiwCxTv5Hs2Pt4to9zqkkQcH7Jegi8oDFdWxDDjJuX9rsSLJSGq833j74n6qRI26Q0dQqyVq2pno4bHonATS7jXQBTe7WOtb7c3BNSV+c93MQaN+nDFNmmp/radS30q5DeMHk1633TVOA7WiR9mK+yqXYhZyEJ2+D14JlycRqfjquDp7xROuwwU2lkK64DOEerdzfRIkcYbni428fmZRfT4QOTYv5ZxK6LJlYHFA+N3XQWLkxjCkKzuwRejWgORwkgmavJyyA3fUiNLVCqwGONUSV7vGo0R+qBFWlGXKlr+/5Xj4s3W8fJkGnEmGUIcrTBC8eUMkIFBbX5k7436BcDStyIQgD3pGqHn4f9pNjbN2pZgYfe5+p3nOaHS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
> 
>     IndexError: list index out of range
> 
> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Looks good to me.

> 
> Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

