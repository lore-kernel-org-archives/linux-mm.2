Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91C6B606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaV8RG8w
Received: by kanga.kvack.org (Postfix)
	id BDF886B05BD; Wed,  9 Dec 2026 12:15:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB6A56B05BE; Wed,  9 Dec 2026 12:15:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF4936B05BF; Wed,  9 Dec 2026 12:15:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F2AF6B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:15:10 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D17BA140481
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:15:09 +0000 (UTC)
X-FDA: 85525095138.14.8A81D3D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2ECF740010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:15:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UaV8RG8w;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836508;
	b=VEskWiarOABM1Sib3gFESunmJ4pHB8dDu4E8E/sWSWJZWc8xLT4nex2qWvz9hXAChE7To8
	6NchrpX/Z3zb7R4BA3pXl3q5iG24mGfXEOENx1EfxnKZvTNPH5pIJXTfgRbrqTE71QCLdc
	UQHV4c8v2oHBI7FaoNd97Apw2iP7eZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836508;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bMYV3olLvTHhHG7kts0rpEglH8vlBNHzl8KB0kF/ZIo=;
	b=ZTjifatDQjIcdr87LoJhzA/WeUHMU2dEdEUtwIdq+dyuJc6Gl1Qieep/NenEmCa2Yk85nc
	phWM1eB0UsgPYsqZ7KqK3WjmKQa0+ek/phjtWORtfJkXeto0Ap8bETdC4gTYmLJDzMLizk
	hFQlpcv94gnR6nnhyhTAPN8yUQIN1d4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UaV8RG8w;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3FB7626CF;
	Wed,  9 Dec 2026 17:15:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E421F0092B;
	Wed,  9 Dec 2026 17:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836507;
	bh=bMYV3olLvTHhHG7kts0rpEglH8vlBNHzl8KB0kF/ZIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UaV8RG8wIgmdfLZLAsn1kJZpj6Ui7dZzb1CRc97xy+6nZY/w0xiMIjeUYL5XbUrrR
	 kZF3XZnUmykECd5rCEAJ3UwV8eIqgRVso36UB7ZbCShfcI1+915VsEoc5LfQdOOEpF
	 Mowo7UCdqHE2YTTV0m/D55spa917E2Hz2IYTdO+kbhE1BPauXbUhJ16qgnndHp5vo8
	 svta4/Nm6iszdbS0lPshtTDaifahChXg1hdFp1viXgT2P3a9BMOQ/d1i+Jkn60SWtH
	 8dB+Deo4JLIEAE+2tdnDBB57utdc+0O+vLAF1SQsAGM6dJht9erLh3M+ItWjz2N8+L
	 HBwV1u6JE6viw==
Date: Wed, 9 Dec 2026 18:15:02 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 17/26] selinux: detach the controlling terminal
 without exec_update_lock held
Message-ID: <20261209-seepferdchen-modular-villa-239058781bbb@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
 <sashiko-outbox-259034@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259034@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2ECF740010
X-Rspam-User:
X-Stat-Signature: 88qnu7y9up3iosasdy1ecf48i1pnep61
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796836508-854017
X-HE-Meta: U2FsdGVkX18JC53mFeFFmyogygVIc1xLH2+FQV5FHiwt1+ny5QbbrW/FO0wZ/Y81BBPsZ0Z53YCFmKDSMSSAET8d4zJVLC5pxltS4lduUfFTeIIdrST96ASZbdXfUGo9JnEvBX0hZuwKju2aWMNGeFncDqj2UITeat1muEEgiGD+oI/szMJM0gaO59rZiCnUIqXrrK9oHG0/QGbPgXr0a7WA0c3GlXGFBbWQ0CJa+kTucmBiBCORnunOdCOOlEFeMu2hrb9C6g1aDkPv+TXCUJMaAEmGDi4WeOCyfmqrVicU4ZBsVCf22Z0LYRx4qGoSijiX10kJnL3GvuSKAA1boGNMqb/NGpN4JyZs6yLtcb829owMboClL5aECnPgxI0l+U9kwYXQqItdL7fUi/+/SuzwOImDxw+FzL8a5xcB5biPv+dL9GzLZT6Kqxj5RZ9HcyM5YkWAxrZ1oJh+fsAWy83CDK3rNPqpJO+PhwDtD4jWNdHWdZCslEwRWKOUuY2OE4amAaJd3mZxRnq3AK0TxlcsGdADWeJzQzsaZFXF8Ei75PMwpeOc0plT1IbSuaKtn9uiYpND5esV/g4wKBvi7xusBI8u69W1RIOvNFSh8gXe4qXV8K3UTkbNEwwptZ4Wz9wneYWLepefZiww779g4CvNvzhPE/i6SDko2OBanlLDKRPNrdj8vspKX9P9B0FrItDJ6k+MJzYrLewtEM89gmptxTMP6ghRMg4J6tWf+tb9lK18Wa0VR6Vv4xaCCvHZAcYHKyHU1NSiot2rH4scAPnioCeknpRqVxMPkgq8j970OleRy47PPUKrt68S5PVtzXGviXydO7JrRoX72HVawrqijaIsanXnpvAUMVeQi9H9+ynmIrGq2NveiR8AIqjmQ+lBrqwB13QjQBqYjeqwxCrZR4H5xJX5wANUjLZyPTbZqZ+VmjGMGdTPWVFhK/7ApHh9RxuGPbZyO/fJC7G
 oExl3AWF
 4L284qcpijs7HwhV27lN1vLPLVyBJ2wCtYbXSix4oxgKt9u1eOtB0bS562OgNHbVzm2y8EXyOZBBboTkclgvSx7b7hco8yHY7GcNBWIuo4oXoajW4ExG/QQNdcAwmti107o3lmcbQxyXVqv6/jGyzL8a8Q0PPwFXjhM/hCRifWfOugUwJcu5MTnbnJLmEGj6Bzu5qApH34OMThAjH0TwpR4Wa4PPHqatgTxBTT30ypv5mcOWwU8BF3RJuOHnDaaHP5cfH0KRfwjFNxLolI11blTFOECk63RDTcaGG1wd9eWINmFvLeYRrsAOFWzWJye+ZsfMZ9OIn/qlD6jvA8qjCSZsT9Pzo50glwkd8yHslRev7HVGyS5Uj5jZeTkbEI/lT9Xu65zLo6inQZbayGLgYJpmyIAYTqwGND03oN+FjnC5bCD/nzj9a4nv4v+rFYl5CoDaQi9WVTpoKMrn3lpENSMQe99mIyxheKVnzuxg9eCX8rXKqUL/Nf9FOHP+1Ef6WHmY2isgunX+IXow7DNxX5QMiummqPiYiI6fBcFAeKLtxvPkiOEi/4zPTmRT10CCxjIch+/6MSWZ6Z/BH47WekRtakaXe0StcoTWkxzRIXaZCZww8abrdxOSW+LfRKspin8pCEBtPWMZP8ZM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:22:21PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can calling no_tty_detach() at the end of selinux_bprm_committed_creds()
> allow an unauthorized controlling tty to deliver signals that survive the
> PROCESS__SIGINH flush?

Moved up.

