Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15416606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAX5/DKs
Received: by kanga.kvack.org (Postfix)
	id 065146B05B0; Mon,  7 Dec 2026 17:40:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 015E06B05B1; Mon,  7 Dec 2026 17:40:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E46BC6B05B3; Mon,  7 Dec 2026 17:40:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C240B6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:40:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2EA17C09C9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:40:38 +0000 (UTC)
X-FDA: 85518657756.15.0B97D6E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7D6364000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:40:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MAX5/DKs";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796683236;
	b=JwEowEhJsck6oRgRMUEvQ9JTbWFQk3vugXxpVbihi6YbdKUQSNyi1GwVKoO+gqzlS0cVg7
	NuwxntsPMV/F5ob9T/UOt1RFsHM0qxVgJ99H4rTmRTw7M/Vvfy056dDZqRroDwfCx+6GpO
	/ME7GkeFrRKLPERNGJ71T7Fkzzpwx9Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796683236;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+BUGyYNxGD2611x/bjdo4bK//fIWTT8tJGwaUXWbtao=;
	b=XMBLj19N7NpTWwoKV+AtyR+wuhpSEfyk4FTkGjIyfkgsaLwSqTGIkK4I5pTZQKG4KlKNXc
	9ymF68Q7NQjFiorYFNEY/7XECd/8IAMFRuGoGTEyuf7AYmSjgg7qGtqluB88Aj0XqC1auc
	b+xdtX+6ad/De2ocCac7HXBCbRvVIoE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MAX5/DKs";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC4A6624B6;
	Mon,  7 Dec 2026 22:40:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825C41F00936;
	Mon,  7 Dec 2026 22:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683235;
	bh=+BUGyYNxGD2611x/bjdo4bK//fIWTT8tJGwaUXWbtao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MAX5/DKs9tgfHbkCijMGV8+0+8IITU6UxVCc/ywJ59qTuKKGUF3kp62lTfTa5IC2n
	 r6LrGxuf4vQm1h4fxiZCgJJdqRP63LaXKmTZLqsnoM9nGg4MU9fuWLLPkRR/rAF7Jd
	 lAGLNIHuHbJqnJqlGYBL1GBmfNpiV2FRxHxpWqxjwEobbn7y78qtXwFmGshJ52ulOn
	 LQatVVii0KR+6HWhikw2MfmdsHSqqggzBKxqFoV0pa9t5Nqjp5EgF3d726wYp586FC
	 kUTDTGqDU9RSNHiV+Dpf7Na0TDGwyvOEX+ZgVH5pfcq1YfZOtueGcK52pWWj8QIzNT
	 7xOyqKi8+PdAQ==
Message-ID: <sashiko-outbox-255319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] tsacct: don't read the leader of a reaped thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, dianders@chromium.org, sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207195925.14861-4-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207195925.14861-4-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:40:34 +0000
X-Stat-Signature: bzr4ki9khucsb9e6qu7ghj884oxbasqs
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7D6364000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796683236-514613
X-HE-Meta: U2FsdGVkX19MRTqLHn5KmOvWbPI4zg34nLgJnfZfHFBGeYvyEsLmMhw4zOoMlvPh5Z/82PKG6SlbNUMmFYvirX1qzEfS+lFC547H2oADGrTeiafyfWT4pFObgD+hAp17B66TIbYZWkucKcWsv9HOrGAcOdFjLRbWAdwH87oLk9GDEu1QBEPWpFi6wt4YEoCiZVDC7JyhxNwHziQFDVEsvPZyBMs0W1Rm4TWXVWMgqyuS7egkx9E0lmtpX/fuBx4A3XNC+cFbaWyNmJRHlJAxOm/TJwnTRmgni2QRxzXjRpQoFy2sE/MzDqKF9CPyS2MRX7X4b+QSF5K7HTjSIdw1ltEVHjjuC+Hhx0q65Kgws6ltU8Kd8rxjyO/rqXNH+Fb8IULHAByII/Fi2I2q6Awb5oKqPVSPtim0plePCllooSxQ7yBpFC5AGFs5H5La3FOu0Ru5sBs/gt59syAz6i2imvwFDuQ2U6Yd1ck9x42Q2l9OqTxKL2MSn/BSpcusws0Gy4estov3lbpSw7Xr+HsKnGI6nFzE36w4RlYrlXH1WeI1BTwpO3BtC+es7hfeEOcUc7RfyfSIvLQnjNN9uC2hI5m9iNrsEm2xhkHzHYImG1R9qTTUCCffRR7FV/qXRKuBblT6zjZrPZlYyR5r/sb/LqEkTIInUjncUtyFk+UxdL7uJX/lEaWBqgzQC7ViV3mqlFJdrsW+MTh6+l1b4roitJ2DhG6pYT/otqItW2dj3wKWLNRDcv3/ySRSd7clEXsq10GWGFtal94zKfTf+q8BFn2sqBXXRBx5PtYXBkPSlTIplWO5VpE0DMR2p7rSxADvcPMCH2eGJ9/FtpXwD6Q79TBY/qJz96W41Ezxw+/u9Y0p7BCZTMhmYCKGk5w7jL2E01wUEprbMZwewk6/GUAM/l/lupRS8HqoEh271VtUooyTyOuuZQjaSdA6PaOcgChouUJcugh7D3wFJSSaQQm
 CEXXQoQ4
 yhmQn9ucS8iEAbxFr3uS+xylW1Zq3nuTfShAe1tuNNcCEdkepwSS19bEShODUQOSKe7HvB0Bj9dMH0Zydg4a6DZMxObN5fAu2UWptGWMBPmfhjl7Z3tgXCqpkxpxa2k9QIEUQ3CW2qSc0McdwHJm9cbcOQllgw/uA8bri+0/uIN8vFtKbPaiNtjUW+jKHBQOYWiDjTgv9xdytGkH7Q1MJ6PV84p7kpo5/4WQJ+f0WNtV+72WlBDZjJvNU/n8ch0kT1dhaNZS6eKFT1z2iKOxMwOPOKLW06Ix4IRSTox2r+2Wuoz6CDA+YlQoTQDdviuS5Nq6CesCyFdXL4/aKxF6pWsDmcQm84AxQettK2W0Nq6EpubOP4imXEOKWzi2vOqs3wdCYIk/O6irPfH+7J/4Up7OlKJdK6Y2U6VfvTc/u1dAECTel3Uu7+l7JWxXNEgeh1QNvjIx5iALunfYZorc4nAVf3HQI5YVrByQjRDJPiZBtEBAZydIf5u2GDAaTbbc2V6a3dQm8IR3R0MG7C4pVLgAvCqdDC9Tlydurm0X9wGtqBBEjX7WB2ibXZdBiQs9XCyvauF/Gq7qvcikcH0beSbxwSSGaq81nx/cml/hFFlST3AxejguXTujjvRjVGiYP2nZ2Ai1YmGb85EAw9ltsfsgZD+3kunsDAc2oK2rB/UFUE/1vFwME6AfovpKqksFwj7vINDGcxbRDMGCSalSI019hqKrPAldg3DzcAHVoWhihHY0tVRNnVvr3PNwBaKUHuw3sttigaRWUhuCHkGLxA9KjLknhUwqPxpaudGHq1LWLF8/5ivBRLM7PXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tsacct: unmarked lockless read of group_leader in
  bacct_add_tsk()
--

commit 9d387c69741e1586fd8f0e001932f6188961fcc7
Author: Chris Mason <mason@kernel.org>

tsacct: don't read the leader of a reaped thread

This commit wraps the tsk->group_leader->start_time read in
bacct_add_tsk() with rcu_read_lock() and falls back to tsk->start_time
when pid_alive(tsk) is false.

> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c7c01..d8e941674fb13 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
> =20
>  	/* calculate task elapsed time in nsec */
>  	now_ns =3D ktime_get_ns();
> -	/* store whole group time first */
> -	delta =3D now_ns - tsk->group_leader->start_time;
> +	/* store whole group time first, or tsk's own if it's been released */
> +	rcu_read_lock();
> +	delta =3D now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_ti=
me;
> +	rcu_read_unlock();

[Severity: Medium]
Can this lockless plain read of tsk->group_leader race with de_thread()?

fill_stats_for_pid() calls bacct_add_tsk() without tasklist_lock, while
de_thread() in fs/exec.c updates tsk->group_leader and
leader->group_leader with plain stores while pid_alive() is still true:

CPU0                              CPU1
fill_stats_for_pid()              execve()
  ... -> bacct_add_tsk()            de_thread()
    rcu_read_lock()                   write_lock_irq(&tasklist_lock)
    pid_alive(tsk)  /* true */
    tsk->group_leader->start_time     tsk->group_leader =3D tsk
                                        <-- data race
                                      leader->group_leader =3D tsk
                                      write_unlock_irq(&tasklist_lock)
                                      release_task(leader)

Without READ_ONCE()/WRITE_ONCE(), this unmarked pointer data race allows
load/store tearing or refetching of the dereferenced task_struct pointer
and omits address-dependency ordering on weakly ordered architectures,
which can cause a corrupted ->start_time dereference and triggers KCSAN.

Pairing READ_ONCE(tsk->group_leader) here with WRITE_ONCE() in
de_thread() would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195925.1486=
1-1-mason@kernel.org?part=3D3

