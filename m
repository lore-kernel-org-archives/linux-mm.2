Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13B28606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6xCQUsP
Received: by kanga.kvack.org (Postfix)
	id 2C50C6B05B1; Wed, 16 Dec 2026 02:37:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29B916B05B3; Wed, 16 Dec 2026 02:37:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E0C86B05B4; Wed, 16 Dec 2026 02:37:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F209A6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:37:24 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B5AF11A0DEE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:37:23 +0000 (UTC)
X-FDA: 85549040766.20.1BB23B2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1057F16000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:37:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W6xCQUsP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797406642;
	b=Wyo1Rvts4LgWfwhIhlPP3ycd/luwYmz6z614RUOTScla1SAHn7chue0/8sUC60iQnUURQ1
	QB0i20qY7baQfI3u8ShGc7DHTWCvjGIGg0WubBM/4fAT+DPF90Ors5/Dn4+Pe76ODLhLFX
	+rPO/b8zBPPk4F/9OTlLdQqutyEdzXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797406642;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgDvBMjIa7SO64hgwgDPPKWKbv4etNbQWCwXhVg8g3o=;
	b=uGzsjhowWPACi9IP4igXAUNfNxA2YrSEJVhZC3oj0s1Ud+TpE+pbk0AWr+aSk/+1J+1Km+
	AvVjJ8sRBlrAQmoSqCgKlkMWtb/4km231+KPMs+aJWdZhW2EwyP7WaSv82GhcuwW6XYYGK
	BLl66a/2q36KvW3k4ZtEqHwlZL0YDms=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W6xCQUsP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A88944927;
	Wed, 16 Dec 2026 07:37:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2FD1F00936;
	Wed, 16 Dec 2026 07:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406641;
	bh=rgDvBMjIa7SO64hgwgDPPKWKbv4etNbQWCwXhVg8g3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6xCQUsPQ8//sGi2Pz5XNBBtwjMshjz+sN7zwazqUuaILfaPT/pE/CuEQuyiI/hxj
	 jzMyyeKvn0ZUIfdOPraTePpBTyXGBQCz3tNvfryInZfD2m7ItrSzOp1RA/KjwGrENh
	 iOhacG/jlZmLc1Il4ZdHKOhFCuCkJ00IsOpUpBca9QwKzcl+jdBG9pxJtptHOVr6DD
	 qQ261p3H2y3EEvjsYdHYwtjutWWhxXST3693CGUlJ1JC+VcgRO66ON/gFqEQN3u2Dl
	 CR3bOSOB6VnDFD44tAg5Kvc1t7VlYbNMlSkevqb6Qfix67PGm09v3gXXkTBr8UZd7T
	 /EM+NtXKKuqrg==
Message-ID: <sashiko-outbox-272391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/mm: page_owner_sort: report input read errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xavier Xia" <xavier.qyxia@gmail.com>, vbabka@kernel.org
Cc: hannes@cmpxchg.org, zhujun2@cmss.chinamobile.com, linux-mm@kvack.org
In-Reply-To: <20261215073403.3376995-1-xavier.qyxia@gmail.com>
References: <20261215073403.3376995-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:37:20 +0000
X-Stat-Signature: hdhn5fk1dxzqssubgs8wjigz9dynq64m
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1057F16000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797406641-273927
X-HE-Meta: U2FsdGVkX19s0vVW06nXFI23Ye/BRMsW3PCOP5BUDTIoyK9ID0HFXNadKx6BDcGBc4gVfuiIJzb44+LVo8PdCHy893CRscukiXJIF9KjuiiQ9nbTfyYxVHP0Kcn3P5cx1dkT/GiFV9vGLGXGXo/YNn+9MletlQ4UYRA0sHOgZwkIXanuHm3M0V2aS0A1PUZwT92CEt9/v33YmTeTZbANWpWD2bEbsrwpTrY7bo5/NSGZFqdcRYE3b+R4AyHlokuaNHbPs2gN+x5jODECfFqqmycx3yJX/iOnQfEzAFVuRw+J8AK+4GBc28NIVMfCMJUjRQo0DtQYL57WF0vevGDwb+2Ro8zQn18XaqG5yhMSInFxB4pyK1KV2nEMm1zhtH7TOVdCIhN/0zduioC4Dy5On1Nl2VzMchEK1jCjB6oA58RejDIH4/b3rxMVCzEn97HX+kPzrfqdilgeRTlKZ17HNgZB8uynYHtW+sVrj2cHurftjqtIKYFtPf8jD/o1KNN675HWzeXo4UiOFR8tORLdDPqKM4cQZs2HsJppPIOhdCqeJmLua03grBm+nZ14TpmGYp+21EMdg/3IK3FowPJtV5jYuwik07xeAew1TWvORGBSecZcL9CwnDWI/0qb5FfsKgFmKnZ9o37bKfo7ncdemv2F1NHGV7uK7hAvaAXhnp7UOg7aQk58TNrLiafn8dXzR6kQ8o0hL+hvGl0dEVzFmEnS/vJWeVjs4vO6w02OIyZgMArHRwO//+DDg1lolo7xOLH1mp1FEBDPGxhacZeNEleYN9YpKIGLf12cLwye4n5l7heG0OP3Pcmia0H/9cSCxhmoT0Iou3gxgwHF+pMgd8LShlX5GtcxaTLjH5dxKmhPth1tBjqSN5FZsaUPnKNuC43bHg12UGBI8JkrqaGxoOg0/iwwuE+WfCIQtaLzDIZStqP/krA3NU1LlIXx4evr6o0/5Etc//PCVOMws0L
 BhiRBs51
 sLmFv0Ey64kT4WPzViVYiONZuafCiIL9sjN8mQAMOguE1adFgdSSfrWbuASMUQJArFhKsRleHYA/Ie4ezBq7BP6ODdiGw8CY8evZo+mFcECsa2hIlpwaM7rJOe+hli7GNqKzCzljAxrsLFd4mfZYt0WOplKGPL/SCUBansG/A8dpMQRrSbnrWJbrxYwyDwJ/0rxruT4kazibsbDulybbFyfE2b4foHswTRrzPBh1sqNCtlT7XuQ1A/V8bnhsD6hrOX1bHdyCWpqt87ERVfKw+ZgYAJMc4ZLUX93TaGi47ClfR2wS3J7BPyrp09Z79LxiSO4ETC4RLMJr3jTlq4vOkNWAlhYjp3ylPDkemIOAcMb8/HwEhhCMDuZ1UWLN+o+UCfLL6sfNp64c8vRqMfhi1e7uk+tqQNZRlYMRfmd1xSLVKjXzORX/FZdT0Iy6vpGm89SLsW9iJLHegLuL3/jFBUaPjkAI1Niv38laZZ/xXoItMvPb2XzFCGf8a6oYa16bvtVZ/JW3AYU3SrL8WHEBeK+CdlGll5RkjHe+2Hlx7K2HGvRth58YMa67lo61UpnDZ6q+uhQsIPdvsYpzkYlfQtK61SB0/+PpkHRd5kDAt2Ir3Yz+nM/ippWii3vQtFiQCYB3qDt9+lPGj6WksIV/VE/RJD/8A7305bbFn9v/rDyffJUnYT5OmUPqqUKeijW26oqQnrKYoBQpoMIrb9eMLjDDszStwqasaVl9IHCSt7d+r0L4TY5o5BJpEx0DbzmbJQ/kyO5liVrPxVRCtcS+0kQKsjODYf0CfFh6Vgz763iZnOfBDvn9O9Ab+bYpq7LvHBkfQDY63OeLi5p6nKkq0F9ZBCMS4MuKdUBg7KB58+ESqZEelzadDtxMq+CaemcnlzcswAb5ZN0KxQZk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] tools/mm: missing Fixes trailer referencing commit 48c96a368579
- [Low] tools/mm: ferror(fin) path in main() bypasses out_free cleanup
  via exit()
--

commit f97d2f3c6a1e2854c884a431676545fbbd3b2a9f
Author: Xavier Xia <xavier.qyxia@gmail.com>

> tools/mm: page_owner_sort: report input read errors
>
> The input loop stops when read_block() returns a negative value.
> main() then opens the report without checking whether the input stream
> failed. A read error after complete records can therefore produce a
> partial report with a successful exit status.
>
> On Linux, pass a directory as input to reproduce the error:
>
>   tmp=3D$(mktemp -d) || exit 1
>   cc -O2 -Wall -Werror tools/mm/page_owner_sort.c \
>       -o "$tmp/page_owner_sort" || exit 1
>   mkdir "$tmp/input-dir" || exit 1
>   "$tmp/page_owner_sort" "$tmp/input-dir" "$tmp/report.txt"
>   printf 'exit=3D%s\n' "$?"
>
> The read fails with EISDIR, but the command creates an empty report
> and exits with status 0.
>
> Check the input stream error indicator before opening the output.
> Report a failing read and exit with failure, leaving any existing
> output untouched. Preserve normal end-of-file handling.
>
> Verified on Linux that the reproducer exits with status 1 and leaves
> the report path untouched. Also injected an input error after the first
> complete record and checked that valid and empty inputs still produce
> the same reports.
>
> Assisted-by: Codex
> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

[Severity: Low]
This fixes a bug where read errors on fin were silently ignored.  Should
this include:

  Fixes: 48c96a368579 ("mm/page_owner: keep track of page owners")

> diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
> index 453da5ba85c58..a003efa412cef 100644
> --- a/tools/mm/page_owner_sort.c
> +++ b/tools/mm/page_owner_sort.c
> @@ -966,6 +966,11 @@ int main(int argc, char **argv)
>  			goto out_free;
>  	}
> =20
> +	if (ferror(fin)) {
> +		perror("read input");
> +		exit(EXIT_FAILURE);
> +	}

[Severity: Low]
Does calling exit(EXIT_FAILURE) here bypass the out_free cleanup ladder
in main()?

On a read error after records have been loaded, ext_buf, buf, list,
per-record allocations, and the compiled regexes are not freed, and fin
is left unclosed.  This breaks teardown symmetry with the rest of main()
and can trigger LeakSanitizer reports under optimized builds.

Closing fin and routing the error through out_free with a non-zero
return value would keep cleanup consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215073403.3376=
995-1-xavier.qyxia@gmail.com?part=3D1

