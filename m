Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 887A9606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdSS3Nj6
Received: by kanga.kvack.org (Postfix)
	id 9155B6B00EF; Mon,  7 Dec 2026 20:52:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C4BF6B05B0; Mon,  7 Dec 2026 20:52:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DAF46B05B3; Mon,  7 Dec 2026 20:52:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D4E66B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:52:57 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BB65680B6F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:52:56 +0000 (UTC)
X-FDA: 85519142352.04.05A923F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1532020007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:52:54 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZdSS3Nj6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694775;
	b=KeKdHnJQwSowWS3jT4dcF2P/8key0rxkGGGwlQlSUtCuSmAqnG/O4vSNNFWgzum0dHhUVZ
	wIubEFzMzgQuhyOS57+khkRQWff2lTtZCAQvCmByQor4mlBkMEHS8e/g28iz8W94bR1B2g
	wphh9qytbDtny02qy2zbJUauF+t8n/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694775;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZbO2gswYERTEiIMiCREuYFdUvBSK53sh/wAzAopLOZ0=;
	b=p9jU3r11RW/a0/WODg1r37yQvsBWBmdcy1NwvVlhr9MqFrywmF/pefa+9wWMp1EMjZL4S0
	Zp0312QGX1lICZcRUHXiySKr2imfo0rsWBEIBPBl/ujRpOGi02z56QxRShin4doa4uzvLR
	cW6svD+n872D78R7bXjk4kHY7MTKJCQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZdSS3Nj6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0981A601C5;
	Tue,  8 Dec 2026 01:52:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F981F00936;
	Tue,  8 Dec 2026 01:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694773;
	bh=ZbO2gswYERTEiIMiCREuYFdUvBSK53sh/wAzAopLOZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdSS3Nj6/qGRKqbjKDS43zHmdY0829VA/zq8uLOJmRwDlv8MZlAUsBOnGChua4rtc
	 tLcysVKmkCxYiFf9f54irqpnu3NQ5byxjX9jrX6Q7LTHhv2HNi/O+dhSkRVx6Fr6JQ
	 7okwttO+XdjsNeiPBNDhAPbk4YO3f+15CixWIJMcvhvXiPOTH5LTE7SZIVFlBF2ntF
	 +7nEmtORCrqoMHTb2gTaMYu6ZKI1sm5W9Br4pgMEseDU8pDjhIzHateHxU8bbRQjvQ
	 1ZBJbn1C9NDL3EJrmA2TnPys7mCjdT3Cs7J7z3NEt0l8zzTSLF1ttmXMj4bE54zKFY
	 5t7iYrJKm6/sA==
Message-ID: <sashiko-outbox-255569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 21/21] selftests/exec: test when a vfork() parent
 is woken up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-21-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-21-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:52:52 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: o56o8iyk58jki7oepwwrsxckkgbm7mm9
X-Rspamd-Queue-Id: 1532020007
X-HE-Tag: 1796694774-876645
X-HE-Meta: U2FsdGVkX1/Jwp/7tKwI1BVABy0GdQLofyK83mXbBwy+zyu44EM/jIxnyf5mEwI1qy1QCNudb3oRf1ylSlkApxvla5Md4Q2E0vbPtQkQHhR0nCjMK/6zGlNrXbqYnialKAE0kWDknxnJ1dwGilASxdYwy6m4BBHITt+YiFNU/LuRa/QHkSu/mok0iIEH1sEofzqP4wls7XCdL1B//rKVlGVEUZAuT1hD4QvnsR4z+GnvpP3WyEqcSiaiUeuPdGm3dIR0L8WfvOdAkqk+s7/O/xoHcrviEUZYKYoBoGnUaFywhLs9wlijCqLJaRF6WccqyPT+3XoigfPowz+hJ2v11QHm7hYpWKe784eAFz6khK8ocJFCFMMv0l2jGYqN9v14mvBVam/HrlnhIBBzZ3ThVo2uHRdgP1YqDR9OU4TENOOajueUVvPnRpf1K4JqR/XGuvr1ldgzzOcHdmt5KlS7hAyEx8oBSDb2sfDrdORZitEBlOU/Ba+aJe1SAdg+On1H4Afct2UXmvKjK9ovlZWxEr5ZlTddd6g0iDz37TacIoypDdhBiC6sg/uZ7NSB5HLYiPBq9JvwD2ro23urVtnj1SaacuyL6//gaSszbp/bcu30tOhLGPheAIcUu/Nc3LIHIT6ZEw8eX1vHNm4dQrIXyjn2a2HFuQTpKKVtotCPO5xIk65Nrw++4E4I2OSELnLdQL5yClkh0o4xsa0BvJjZ0v9V+L3Q2bQEt0w4MzbWKh6iaTUysuKI82OlH/yYCBkobWEbmT15hj5bRb53CWruIo6AwWb8H6a+HSSjoi6G7PRDlDKhCzgHDixolVq13G4s/1cKX+eSTrbMSOuB/adJK/qpde6EMYfEL5WMUzqwEqOOn8NxLfa9szbd6M1Sf2cd80FRMKciQCeZuT//l7h45coDngRXglHJ6zO4Fbze/OE51Rdic2eqdS9X5l1xRm0i8TK42OyzRNMju83BDNh
 cBowdlBB
 gLiD9c7VpvxEuP6mHqbDuBGpbmYRzruuvpqo4xEPY4hFp85U+RfZC5FTxevuXDsvDIZ14LQi6nu4o8eypn1X3mG1r00wolWi7YkIPnhE/AJFXtIkJoX+sQuQ7PapBVgNUZTfyJwL2ceJA2G1BhjYTWDeOeQQ6t5a1MYqFNNwUE15IZjwBf/crS4K305F0lla6efFEl3Hna5BGzhWM2MeH6TBAHwW7ksvJaP3HatrY/T3aU7/6F1VocyRVQfVWx5F7xBUzBaGdC9zud1dihgckEtymMzXHOsNfykS31MSj4mZSxHWNfg7B1fjK0mobd7l6vwyQs0wPlZdG2fCuHNw8hAXbZQ69Nqxd9urMVaqNlbSmh1Fv6NgRmCB8YJ4EWfTQBAQbCQkX18ReMiBMHDk50CzNeygQ88LkOtu/J6G0Ml6DHSYjmcTF0hXByino877SZ7e1GwixEmThgom2KMHN+YgKGGiCUXc1Ljmt8Lcx7AS+Z3phxOQgSnzm6g7O9c/EhMCpBKngWT9xeGiVw1ejUsgxq5z8oEQtSfzeW7AUsa5N/WnwSDYiVNRtuzWB7EDa60g8KqhRfUYqUw6fVYx8ACgmCOs21LbkdRSpmAfCb2rR7w/JQFyxh8orlEV0WUr6S+tDBoH8g2jaIEFQfPQuEBto4ojV8mONXyQUeESBh8ynUdbgKggy39SXIDimp+88jDOtOJcK1I1P518kyPbxsPRLe9Uvv3a/DskfsXrFHnG5yT4O7QTbPoOGu+Fa78yKf2WWCKyiXaQeSXA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/exec: unclosed ready pipe write end deadlocks killer()
  on error
- [Low] selftests/exec: PID use-after-reap race between waitpid() and
  killer()
--

commit 23767f2ac391c642d402bc0610b057c743b9ac75
Author: Christian Brauner <brauner@kernel.org>

selftests/exec: test when a vfork() parent is woken up

This commit adds a vfork-mm selftest under tools/testing/selftests/exec/ to
verify that a vfork() parent only resumes after its child has left the shar=
ed
mm on exec, exit, or being killed mid-exec.

> diff --git a/tools/testing/selftests/exec/vfork-mm.c b/tools/testing/self=
tests/exec/vfork-mm.c
> new file mode 100644
> index 0000000000000..43cdae8e1e7b3
> --- /dev/null
> +++ b/tools/testing/selftests/exec/vfork-mm.c
> @@ -0,0 +1,363 @@

[ ... ]

> +	if (read(tell, &pid, sizeof(pid)) !=3D sizeof(pid) ||
> +	    pipe2(ready, O_CLOEXEC))
> +		_exit(EXIT_FAILURE);
> +
> +	for (i =3D 0; i < READERS; i++) {
> +		pid_t reader =3D fork();
> +
> +		if (reader < 0)
> +			_exit(EXIT_FAILURE);
> +		if (reader =3D=3D 0) {
> +			prctl(PR_SET_PDEATHSIG, SIGKILL);
> +			if (getppid() !=3D helper)
> +				_exit(EXIT_FAILURE);
> +			stat_reader(pid, ready[1]);
> +		}
> +	}
> +	for (i =3D 0; i < READERS; i++) {
> +		if (read(ready[0], &c, 1) !=3D 1)
> +			_exit(EXIT_FAILURE);
> +	}

[Severity: Low]
Can this read() loop deadlock if a stat_reader() child fails before writing
its readiness byte?

Neither killer() nor the surviving stat_reader() children close ready[1], so
read(ready[0], &c, 1) never sees EOF when a reader exits early.  Because
go[1] is never written or closed, the vfork() child stays blocked in
read(go, &c, 1) and the parent hangs in vfork() until the harness times out.

Closing ready[1] in killer() after the fork loop and in stat_reader() right
after write(ready, "", 1) lets read() see EOF and fail cleanly.

[ ... ]

> +		pid =3D vfork_exec_tid(tell[1], go[0], self->tid);
> +		/* Look before anything else. */
> +		size =3D mm_size(pid);
> +		ASSERT_GT(pid, 0);
> +		kill(pid, SIGKILL);
> +		ASSERT_EQ(waitpid(pid, &status, 0), pid);
> +		kill(helper, SIGKILL);
> +		ASSERT_EQ(waitpid(helper, NULL, 0), helper);

[Severity: Low]
Could reaping pid before stopping helper allow killer() to send SIGKILL to a
recycled PID?

If the child finishes exec and wakes the parent before helper issues
kill(pid, SIGKILL), the parent can reap pid while helper is still running:

parent                              helper
vfork_exec_tid() returns pid
mm_size(pid)
kill(pid, SIGKILL)
waitpid(pid, &status, 0)
(pid is reaped and recycled)
                                    FUTEX_WAIT returns
                                    kill(pid, SIGKILL)  <-- wrong process
kill(helper, SIGKILL)

Killing and reaping helper before calling waitpid(pid, &status, 0) keeps pid
pinned until helper has exited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D21

