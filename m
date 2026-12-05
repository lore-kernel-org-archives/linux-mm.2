Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6ABBE606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 14:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVB/wGJ1
Received: by kanga.kvack.org (Postfix)
	id 686C26B00EF; Sat,  5 Dec 2026 09:13:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 637156B05B1; Sat,  5 Dec 2026 09:13:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54DB66B05B2; Sat,  5 Dec 2026 09:13:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 383406B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:13:43 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AD0D316059C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:13:41 +0000 (UTC)
X-FDA: 85510122642.17.24097B3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id EEB2120002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:13:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UVB/wGJ1";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796480020;
	b=cPdwWjAQJSZePZYpNJqSLCdYqXG8O4WrC+hP5Nv6kfYmnaO8fSBun5NCgC8YQwGZXNAWIt
	cDrWOUcYqeFyFawQTqAeCX5SkHRsB1Y1CJ2gacXc8lkWEPCwxrQpLEFrPQDI653LDA1glU
	6dR+xMGZKeaNFTj20yGfHHjIp1YZUBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796480020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=toRAWOkOitopWTISWo3ZcSCRN87YgcJHV6OVaDxZ7P8=;
	b=zEWEA40hvhEnrp67F/watXnaNKjT1fmsVdO4LnXkfIv0ce3wWy17DEPMoALTyPWkFMhhuI
	3zvHW5SbvfllB0i4A6zz4eVy6pZLy8s+7/mYOyRzPFpFGpOYMHD69BEh4zkAVzJVsoen/m
	lAARmlpxSbWwpIHH0+AMJK1U561fbCQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UVB/wGJ1";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5BF7240D69;
	Sat,  5 Dec 2026 14:13:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A185E1F00936;
	Sat,  5 Dec 2026 14:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480018;
	bh=toRAWOkOitopWTISWo3ZcSCRN87YgcJHV6OVaDxZ7P8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVB/wGJ1IvxJfQqHMFjq831d0XlJfoOlOMqwJwcbW54OncIkRtuXwyJfh3GGAYodK
	 uWp+f0vnRbzjEussgqAVVtYIuX1D+sYytw+7TBcBPZa/BE2vJxsyn94y56O8E6sCqc
	 UaT00+j56q0NWWmfVzOemGTWv5qD5TX65hW/U4XDbyDgZ+YtDRGIfGfatNvNSn3gYI
	 mfwOQx+nvHSu/jozGDbnxOXeDn8sThKL7ZHiXO+5haGHpore/ieQlY+3+hCYjZRDlu
	 ohhTPAnqBD+jpiGQvjBkZEdyw5veFgsbNUXSrkBwEt/66qoNmJRjdGo+EKXlla5byT
	 ju0Lomn/ce6Ig==
Date: Sat, 5 Dec 2026 16:13:34 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: bot+bpf-ci@kernel.org
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org,
	a.com@smtp.subspace.kernel.org, juri.lelli@redhat.com,
	kees@kernel.org, kprateek.nayak@amd.com, kpsingh@kernel.org,
	memxor@gmail.com, lennart@poettering.net, liam@infradead.org,
	manfred@colorfullife.com, martin.lau@linux.dev, matt@bobrowski.net,
	mgorman@suse.de, mhocko@suse.com, mic@digikod.net, rppt@kernel.org,
	neal@gompa.dev, oleg@redhat.com, paul@paul-moore.com,
	ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	martin.lau@kernel.org, mason@kernel.org
Subject: Re: [RFC PATCH v10 01/28] userns: Factor out idmap validation and
 commit helpers
Message-ID: <axQcDjIibe6iP9Uu@kernel.org>
References: <20261205032633.1702772-2-jarkko@kernel.org>
 <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>
X-Stat-Signature: cshu9p6884gkp15bh5ck5m15zcg3s7iu
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EEB2120002
X-HE-Tag: 1796480019-520436
X-HE-Meta: U2FsdGVkX1/7gPm1ZlhstAcH8V63Xl+hvRCJR4fMqsRIOxa2E+2vqRtq2C7sRLU/ALPXQu4HCJHTzX5uHm/bpCNhERfcZptpvIOx9D6+JviLdEdBL6S7x1VmmfReH1/VTLpMn2jQzqaCfpqkrahbuC5bfJZJhBRNgX9I03GLgYssQSYWn8oi6HdzMwG+SsoV4bA826h9cz2dU4lf9dSCPTIlqTNhzUfURxXL0d/0zzqxA+pSvWQCfnAjkeQ6OLd2oaFxOvM6d98WTUKs8CN1dIweYYxdiEvETkeL42dAjNiTuJR7eDA3bUOO25I6GTWc+mllvW88UjlmEusTh5BTfKLSKmGumj1QhMV80oPU3SJm3nIQ9qpnf77ihXkWlEWAbAMWoxv2B5KyS4fZg+UxUeSm1mJ3byEtWfrtjfrtn4/gMo83lqZ40uijh9HQOVtD0Zzs/7d8BdtBhLnYscgyLsJiTP9L6PW0N7To8YT0k2JDZWaoZhg0mZCkjO9usmfiNkLLDNM9Wf/EgjEjt+MQK2NtDJNZDcX0Vv/UyJcetHF/6L7ZZElIRGOfXLi33src1cwt+q8KcqkT2zSmHtTQO3iNmU79CWjVSA5hhkfrpVUKBk1RbCB/bL8qHaUTQXsJmEXP2aip9DpX7/eDA24x1qZhi9whmF7YXJr/6SIFDXFcYNWow3RDCjuh9VIiRxgQ1lCo0RM/4bFmisNA0dO95n6C1dgUoOIgMT7iJidFhp91Vt1xcif7cbuyQ6Aq+XSgA2hVTNDcYyMS/gs04a9OILE6Y2QJrWr8lomyLf51jqE7vJtRpHKJ91xwX04hBDa38tn0mKg67x09HaLVnrBSxxi7v8UQwngZMV+7QQhj4GZwBkRWtjKjwRxLGoBZ9kYP3o615XMOQh0/YxEWwMJD9RGDcPtFEuzmCW2cz3VlNNK4Lme831GERYjsAg0VWMT4Eo1WL5cIKTxdhu/CSSA
 pBygyjyC
 K1bxwmUwhknQbmz6ZY6icy+mW1g3DU3mPQ/iyZByKfMiFkfjbgwqWwsn7XFxB6ururwpRT0eMFO0+G54ZvPZd1UJ7f/5sNnZwSsYZxLyPYRCyDc7jtg7Sxsl/mE10jaCdtUOy6Z8uzsDoIKOpPlVjz19nc+wPsUymcX8z5hqCR9TnBIShLq4Q5EZOCLm67U0STydk0TU3Ao5QRTLs8aaW/Vb5c41Qx7+2QJyQi9On5HUOR/NtUodvnqgRbLSZhR+soC+PE7DoPucn3TplQ0EbfJkYPWM7HrtgwQfO5zC4EvQJudG0vVrK7pszrOOLihbBYzJhbYR9SI8mSfXSKhmx4Ap/NPYandwJ3dq1eA1hdkq4pdCrLqvAOCJhGknMA/iXGjowiNEMx2ev63l53H3trhW6IWCYLVnN0bWhQ/IxzvPULN2iELbXQ1njES+kyYRRgaSo8kAsDyHSiKqTxtL05I2EcwzLYli/ebS7NODdjXhMPvt8JUlKyKaBuszjCqZ6oh6JTPkQfmbKiLmXGh5nfiEOcCSAADykuqjFPTGftYTZVd9iBo8cmCaAAQf5IOqQw6ZREPc/K9R+ayFwdJADCw5r6Uqm9FynzxdI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 04:01:58AM +0000, bot+bpf-ci@kernel.org wrote:
> > userns: Factor out idmap validation and commit helpers
> 
> TL;DR: Commit message only: it claims "no functional change", but the
> extent-limit check and the map_write() error-path cleanup were rewritten. It
> asks the author to say so and explain why they are equivalent.

This, and other commit message issues reported by Sashiko have been
addressed at

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=runfd

Other Sashiko and BPF bot issues have been addressed too, and fixup
diffs have been sent as responses to the corresponding patches.

Ucells is a Cells v3 ABI written in C:

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/about/?h=main

The gist:

- Ucells uses seccomp user notification to intercept Cells v3 syscalls
  and handle them in a userspace supervisor.
- The supervisor uses runfd to stage each cell’s namespaces,
  launch its init process, and track its exit.
- BPF programs enforce per-cell isolation rules at runfd and
  other kernel security hooks.

It's much more realistic than the Python daemon I had.

BPF LSM is still relatively fresh kernel feature that already exist in
the mainline, and  would really need more use cases so that we can make
it better.

I was wondering a while ago how I would practically use BPF LSM. Now it
found its use case :-) I'm glad it exists; otherwise this would not be
as conclusive as it is now.

Br, Jarkko

