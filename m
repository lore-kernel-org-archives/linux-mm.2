Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC571606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 08:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuEwch6b
Received: by kanga.kvack.org (Postfix)
	id C3B1B6B05B0; Mon, 21 Dec 2026 03:44:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE9676B05B1; Mon, 21 Dec 2026 03:44:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B01706B05B2; Mon, 21 Dec 2026 03:44:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C9CC6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:44:49 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E2A9881444
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:44:48 +0000 (UTC)
X-FDA: 85567354656.17.C54AD19
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3FB2340007
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:44:47 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iuEwch6b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797842687;
	b=UI6eIVMJFUF2VpNUcIKjrlZuJ30SuQa5UoZ6oyKM8QaISB2oeNZtPV3W0xUzfVBOK0hfYL
	Et6uoeZ0qgd9qtZ1wYS11Qv/yZa2ZtZy3hV9isHLIg94qK572agqkpAiH383tik7B2QySF
	H/08MiGCavlWX+9cX+jP6MriEU6prwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797842687;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OvT2wTDg8KSAbKNvmms6U6BrV89V6OUDluC+X4Kr8dM=;
	b=0Fs79SpNASEuSf9Dm8lkSJITJk0mqzwZ4lDGdhDeFyErzA9XN7H292a3z1CAitMxMDnkbr
	Hui6GVfCiRD4t96PeeWglbMIXssVAnRAABlXC5A3RyvaiVJ3Zfm1a45I81NMC8/qeG6CWA
	sUh3J99l66jbQbG/pIlvkzKVsa7HeSM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iuEwch6b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0D7461C70;
	Mon, 21 Dec 2026 08:44:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732831F000DA;
	Mon, 21 Dec 2026 08:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842685;
	bh=OvT2wTDg8KSAbKNvmms6U6BrV89V6OUDluC+X4Kr8dM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuEwch6bxxNyyD4CUBJJk88sikOnekfpZzmJ6Nq0MJB3/ZJb2DUIHO6Tryrsdh0GR
	 CWLYI2EcooNFFfrEMwVme7GFirSi20ZCHI7Wh6WOhbT7vtDmuIxO3+gvNWRPXihUH0
	 ZgmgrZkdgDjt2gLgIHhyevuUC5xLcoWFAWpjMg0KiGsLejoOkqm5MAs+3V+/Clb3yt
	 cXvgKDSTNcYcyO6vwg5AWM9ECAH+w+STyKWcpIHS5ZnlzGYXfzZTwaMe8Rs8naty/Q
	 LpBI/OF14pF7jJq2R3iv6hkRtrXsRhj4WrT1umYkPEpw7dEFY/HZvA6YNmNKpbpyvN
	 9SFqZse2YpOQQ==
Message-ID: <sashiko-outbox-281258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn
 dump fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261221083400.629876-1-lienze@kylinos.cn>
References: <20261221083400.629876-1-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:44:45 +0000
X-Stat-Signature: yctiiphopj74hxo75jhyyix5uoytqrcp
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3FB2340007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797842687-124419
X-HE-Meta: U2FsdGVkX1+pZija4pUtZ4Zm8omiyoCppL1zBAjARm/1xT0V1mvQSL8KjV+FO8PA8U9V2E0GknqQ/Jurs0Hc2XcBTggAdNFy7ZdjchWVVNd3mr3Ly30jrFKLD8PWQfjW7t+BfVCFxbcKBrcxo2+pkGwGMsIg9CIcL3Cns/zxOZQ/cGRmsE0Uc8um5/a26aHnImz5d3T1DneH/tdAC9rTKvupCB5Uin7Om1zG4ewgfkHRzJ2/Em/0nFIC1PJ8RxlcHR6pr3358bmS+PAVvJX41lFGelVF3/owGnZNMMteCvr82ZBCGKaKRSSI3xj1X1q74ziUiholhJujHbeHl0Qs2ILSc2BB9dmkB62bmUemp5+ycZh+9jVJM44qtxt37PmKZ3OuNMhswp+4ejOYz8aJBXXBCwWrS+UbswMffpGhpap0F8QvO6uxgKnnghYgf4oqzI+cD9kxBE39IFN8ID6gl5s7lUxFAIhaWEpGsRmodic6HhCaKj0iFNtsdC6gVIpm9Ip8ncQafZq6MyXpq+qxfP6vOm7cW3IRHcSiAymuaU/k8sYiTYW8NFM4ySqKyc77UEKrWML02hSHHg3JTQiXD0Rkb7dm+DVxoiLpTPSeHxun/WsMJmgxibIGJ7NEF4uZg9Hli7grbkFfT1ZP6YNeeLunbe+sHoo9CdDuGUOVu8jsP3lnBpvCAKKeXkDW6bizdonncQ+eW66r9lW/gOLeA8toAPllYcS4CErfsH9buhBLIFEnnUKuWJF6pWt4R3v0xervUoyjlBh9jOo5T7gMoKH3JSVQLDgVgPx+xka/xQgEuEsBPJjuYbHUSXswY3zdGSKFI3zjZcP4XvDuFlrZq4YSMiqZMndGABlGfDy+lJnGCCOUDf1SBBmgPDwOFVzGsTJahpe2SixmvSe2ZNn6Jfaffen357zM2mWgnMNuz4M/CptabGr+VPrR46th+Fy9Lk+HkZWlanGZgREZWWT
 WcXI3Ifd
 sRsdAD1IogGRwcYjYD1R9oLmJHcvneMRsfZjkM283kvCkMH8D86n2B3GBScSQaokJ8XzAPl89bvyX1Pl/Xh+xCdQrPk35MTfTmAMT2ceB9wJjNxHEEx+piTvEjovBf+09aMf0TWrC3KThppqoGmT5acXAJuibozjRpgURsc37t+O2bkb0uL9YVUsdtFTmbciclIVsvNij1xiiiQj36eBF4EFZSZVyKNKfW8bkpknpWjpCPnwWqdtjKFUPBJxZS6LUibwBnHcZRxomA5mwoe9VMa0hIDsUTCHWIh9KqB2E2I3zLG284un69Yembd5sVpIASTaqkeXylFnI8lgmOL0N/KD6xCB586KMg0nK9cN6GZhyyihCD+4CEnUBUJmUXdaiYGzODC786zt9L1uG7o3zzG67vF7aDKIdPn291uiHo0Jnyi9r3cKwReWxL1WrRVFynxrAHYFC5+GGMkZtDGF/RdWCt95bv8bMnDVcTHgJzfTOcsU9XGeXQZaa+lnY1zcCoSWikuQsNTLE/b4L2NNT7KYGWNVsZ+e6fv24XIblMpYv2buNek679PbO0EbXSWST4TSEmSRdwNWN41OMl6VkbnL7ZLW8uNoCrZvtTIS9dQmDJjaGZUmX87nvbfp25ryU1Nc7v1ezX0MH1iJfVXg89cBD+JvIruMh9YIr96N9MW7+DY3KtaLtBDqHiE7OpFOM2uJDjOra5QPwbRRVq1Bq/SfaUOpUEXCfcRyxU9yDUAihDY82Np1CePdL8uu3y4ifG1Ci62M1JQMSYWE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/damon: unconditional ksft_skip masks post-commit
  and JSON failures
- [Low] selftests/damon: missing Fixes trailers for drgn-skip bug fix
--

commit 4db30e0cef667caeca7126a10d1686cc21ba846f
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon: skip drgn-dependent tests when drgn dump fails
>
> Both sysfs.py and sysfs_no_op_commit_break.py dump DAMON status via
> drgn.  They exit with 1 when drgn is not installed or cannot be
> executed, which the selftest suite reports as a failure.
>
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.  Change the dump failure exits to
> ksft_skip in both tests.
>
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a selftest bug where missing drgn caused test failures instead
of skips.  Should this include:

  Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sy=
sfs test")
  Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON stat=
us")

> diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selft=
ests/damon/sysfs.py
> index ce54fa21c09fe..9c52c179f5c58 100755
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py
> @@ -241,7 +241,7 @@ def assert_ctxs_committed(kdamonds):
>      if err is not None:
>          print(err)
>          kdamonds.stop()
> -        exit(1)
> +        exit(_damon_sysfs.ksft_skip)
> =20
>      # resume contexts paused for safe state dumping
>      for ctx in ctxs_paused_for_dump:
> diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/=
tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> index 5664f75186bac..7bcce6f0007d6 100755
> --- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> +++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> @@ -51,7 +51,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('before-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)
> =20
>          kdamonds.kdamonds[0].commit()
> =20
> @@ -59,7 +59,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('after-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)

[Severity: Medium]
Does unconditionally exiting with _damon_sysfs.ksft_skip mask post-commit
regressions and json.load() errors as skips?

In sysfs_no_op_commit_break.py, reaching the after-commit
dump_damon_status_dict() call means the first dump succeeded, so drgn is
working.  If commit() causes kdamond to exit or corrupts DAMON state,
returning ksft_skip hides the regression as a skip.

The same applies in sysfs.py, where main() calls assert_ctxs_committed()
multiple times after the first dump succeeds.  In both tests,
dump_damon_status_dict() also conflates json.load() failures after drgn
exits 0 with drgn unavailability.

Only the initial drgn execution failure should skip; subsequent
post-commit dumps and json.load() failures should still exit with 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221083400.6298=
76-1-lienze@kylinos.cn?part=3D1

