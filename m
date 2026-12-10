Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66343606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxoGrG58
Received: by kanga.kvack.org (Postfix)
	id 173476B0684; Wed,  9 Dec 2026 22:20:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14BAB6B0685; Wed,  9 Dec 2026 22:20:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0875E6B0686; Wed,  9 Dec 2026 22:20:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D86AF6B0684
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:20:22 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 63E0DA05DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:20:17 +0000 (UTC)
X-FDA: 85526620074.24.CECC4F1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id BB58940005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:20:15 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oxoGrG58;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872815;
	b=ingReBmcgyS4FdKU0du5EbF+dhW/IVZQa1bSOhGXaRPpsxJ+0SfhM/gS+KkHNFkd9wF0bO
	Y7bon+AlUfhG3qOS14aHc0oFSZFtzxzwW29MZ+ufq+MkZHO8Nb/gf3ZO1nwlc0ci9khFX2
	gOjkcbewIMkGGQhHwuFtqMzPO54FBeA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e5j4CsagoX4eBskOd7tldpATLdEmqg4X+k9jAC/OnAk=;
	b=cQixayIm48MQ7L4+3C0rRa2/SW+/ImtB41L1r9JlfqsCTcpKKfvXQSgm1zxgJpyxjGZZLi
	XWQ2X2wTLxhlSL+7kdQGy6ZqiMYkXJFrwYM+djM/AFoSnS/Ic60wVtmEZ0Rw344VpOfINr
	HMJWRQnztJ1Nlqw8nCWwcs/OJ72/ukM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oxoGrG58;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47DAE60DD6;
	Thu, 10 Dec 2026 03:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1001F0092B;
	Thu, 10 Dec 2026 03:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872815;
	bh=e5j4CsagoX4eBskOd7tldpATLdEmqg4X+k9jAC/OnAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oxoGrG58dsiogioRrdjwptSvJrekwAbkVryM3N8zsVZU0V6YCmVWW2GgegpWGkDFW
	 vDje4/klP6qnT8S9xTfItbNJrN0jQE4NxNxovri2fC5fri4vlRaKlKY/aOGvpxCviK
	 /nfa9gKhxJi5ihR4NsFCawhm7SD3ze9T4yFj2NVbJl/4HI5getl+CXKpYutEla+/ky
	 MG8YaaDhYIKu6E0feF8kDSQSXfCnP47IuRKleolWhdc/9KgtomXiLEFMPr/vl04zZn
	 +kzZVlWe6na9uAyhzRdiw5oeHx/IpK1f4gAZzvlFLF5PpHpU8Gk4lU1uylGPsb6yJ3
	 ZBIu0DH7aHVaA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH v3 0/2] selftests/damon: handle early access_memory exit
Date: Wed,  9 Dec 2026 19:20:06 -0800
Message-ID: <20261210032007.95586-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210021206.112209-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BB58940005
X-Rspamd-Server: rspam03
X-Stat-Signature: d4sg58esdxdpk6fuz1uz4ti3y7c8t5rr
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796872815-467839
X-HE-Meta: U2FsdGVkX19Y3qgTfmWL++ft4HzY49ch/IfxYtITG30l2vmf9vkOtLCl7w3wp4mbru076tKDwYMgVOlXxHQ3M7HXN30btBwIQVNMKc2hsblyfBTmyCG+6aUh8YMfHhx1+kGiyRzTjo9dRoBYpbetzBHn8TYj+0g1LkXF19nl813x7UvktE5yj+01rhrJRdrhHWYvyjZ59fQUs3IZOpq7gT3djfwDjTM/w8DVUAXtl+kP3WD6VmF1SJ28FiC81GfJ8ITaTJL+FX6TM1WAnriiD4GCK6nBkm5fsQ8b/GNNovEJSQF3zc7e93gGo2klkMNBFjIGrNHnc1Lh3HQF1batJcJkoFkKn4gRvntFJnch+XJ9hVGn/QnemZ38eRK/f9PeI0ls7aZcL5fqExccjpACkT9Mgm1+DGHQYU9WMzycyKTEfOz/tp3C0RJ0DVMsbFzxKnuV8xTa/JvDaJef5aMguvVaKcWa+S8lDIwUcSZ0dRMWC6VnH73ltvGBTgeuIAVe4RnCajRffrkUiHGMWfFW8OOCBWWUxz522Pv2QaQDf+lcgevymsuF5E8EHAoxL2jqa4Y2WA+4ty14h08k805KGbqcTJ1cdMNEah5l8rECfXA+QlxLHMWon7SoKU8yCqzSEH5NSXKYsEJuYQ08s37pbCpdEnF5chg6v9TI1l07UkYDsOtwgbyBtxNwwoGT3ZPE8GZR8/Ui7Y//ps7T4TZRrkH15P7R+mxrFs9W0tmyXzX8o7pecRXfFeyWEt4XIMN/VHjySt0INhloOaOLMjHIE60ZuFd29GBy3SNT9P/yDzci7na3C3Nr6t56Y5mVUtbH/9WmKmT2ksXabvxCWNwTwJXHwltMv42XEMrywECCRee95RdrRfQcF7gwxdIHhBU16G/ySLM4DDUeLMDnfmLlea/IG2U0s3cIqr6m9b869OQ7CnJcx8PdOpREPvvaCe7c6PY7nNF/Cp0qQRmd3Yf
 yxgCUHH5
 YqekilgTSTYg85pgcF5FtsxtRhWEHgWq/2UhFBAc2+eSgiW+MMFKWsBxBDXLkImnl3GJGxAha+EJiy0WYxs12XRTTiwkvGOGGsZ/K/ncFallBRNEB3lOn3pBcF7ACi2mC05fHasMK9xQ0uPp0ENopYp4yx9oeY0IL7rMCQE8bLd9bY7iCKG9Lgme/ezm5We9AVKDqAPzRmxZw8sjfLv9bqhmcVBOlo01Wmz16eCqE/PjidDSlGUOB8e0y/Oqt+nWmcOaX/YPMk/fsMBKL6cCel6OLl9qz5THEQEhrgekQ/T3DbcxH0ttLH7Zz5+iMqDFZJDn2TROyaTe0rXDW2SNdmP1brfZKsXoLq9R1El4GacrxbiMw38vDc9gehSN+N9BJR1stHSM3K9S4zy31YwMjjKTjtKhd7py9ohjiOyHehYZyxlhf+nX7w3/yCci/bvigOv0N2Wy0vq1asvrVVC77S/y3PdEDiCvGJ4G01K9YImbBNmtgNVzxCQnKDJiLNRbgM/7uGsISvoQCSBZtSPp6+5wGFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

'get_maintainer.pl --nogit --nogit-fallback' suggests Cc-ing Andrew, but seems
you forgot doing that.  I Cc-ed him.  Please Cc all recipients who
'get_maitnainer.pl --nogit --nogit-fallback' is recommending, from the next
time.

On Thu, 10 Dec 2026 10:12:04 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi,
> 
> Both tests start access_memory and read DAMON data while it runs.

I think it is better to explicitly list the tes names, E.g.,

   Both wss_estimation and damos_apply_interval tests ...

> If
> the child exits early, they end up reading data that was never filled
> in and die with a Python exception.
> 
> The v1 made them fail with the child's return code.  However, SJ
> pointed out that an early exit of the target does not mean DAMON is
> broken, so skip instead.

The above paragraph would better to be put at the end of the message.  It is
not appropriate for git history in my opinion.

> 
> Two patches, one per test, since the checks differ: wss_estimation runs
> access_memory with 'repeat', so counting the collected snapshots is enough
> there; damos_apply_interval expects the child to finish, so it checks
> whether the scheme stats were filled instead.

Other than the above trivial things, look good to me.

I will add this series to damon.git for-next tree [1] after 7.5-rc1 release,
after fixing the above nits on my own.  So, no action from your side is needed
for now.  Let me know if anything is wrong or missed.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]

