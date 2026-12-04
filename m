Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A69F4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVCyuySG
Received: by kanga.kvack.org (Postfix)
	id A53D06B05B4; Fri,  4 Dec 2026 04:49:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2AF46B05B5; Fri,  4 Dec 2026 04:49:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 919C06B05B6; Fri,  4 Dec 2026 04:49:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6B0AF6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:49:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BB1C840311
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:49:55 +0000 (UTC)
X-FDA: 85505829150.21.10B64BB
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	by imf08.hostedemail.com (Postfix) with ESMTP id C3CB316000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:49:53 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xVCyuySG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.72 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796377793;
	b=09Vxi6W2+vzWlwWpeDMpGfnFJFVVeYqKrkW9jKmXoefcbIEmrDoaNJH4c7vXSazWg72TbX
	pcOi0cOsB3dqLVhJBPqmQaddAHUcIkW06CoKJ51/t3ymNV0rTKdZ0Ped/nqOXw5ClMz80X
	mJ7zEfjLXZj+pQZmaqfMJuTc5a7LqEs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
	b=8m+TMUETrP4YnvaHeW0ZMAG9XzIfIt8cESL/ExFmMeKeBC38hXqPXRsTobq0OqIl6YPx26
	3KBJprAkJ0yw0qaq2NYpuE+ZXNbIPKsHzRFNKrKYSL4a2ZwiQmKgCpOARiY6U6emY8gglD
	dadrvLvQbFnGIrHht1m9LGY9xmP8uoM=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xVCyuySG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.72 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so502040fac.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:49:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796377792; cv=none;
        d=google.com; s=arc-20260327;
        b=GmHSTyeO50/fMaUmHFeqf/FcGV0XUAB0HbLePXMJDHZbI7b6FO/aQO1t/GtHtNyF9J
         EVIJKpHibr4z/EOBzXHmUazhj269Ner+xKnvmjPoLTyT2ZW1C/Sboxk6Z4cJlcUVdHiH
         sYwL7rBtiLRVuOn4+OXbEWjGUsmVsjE2J5YS6HXpb9T/QasEA57M6x5pVsNePu3o2nri
         8PDu15x/xgKb6o2Q8jy/iYYTwkKB7X/0xWDPMOC/RZgjnClKAdm1o7NfYZUPiDYgpCQY
         ZP6rvWE03sid9bh+gQjRt0pizNQRWOLuqRNeqOf5x1bMCQryJCOTmJ1cB6sQ5+JRdsXZ
         f24A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
        fh=Lmx65uFwwT/ZGo6vd+NwL3/62e/wc3XkZ6n/Zye5Yao=;
        b=FUZtl5QiAWweup+5U0jHGGW1vfBZeURJh74aUL8mOE6uyfIL2UEzbpeRqTgHmZisiP
         rFIcZP0FzOkV+Tj3CRE3aoQ4HMCcbfN3k54kUwdq3SJ56Cq8S33RLn+uSuB3NZtu1IUy
         CMw3fLGrpn2RaEmL7b9RoZ9PoKXKtR0s5W6u3ppwMR3NlZFIV/P1yI55VGRsMUn1aecu
         n6xXAafHsp3T8mEaBbTG8mSDG2odeS6xaVe3vtb/Vh+l5lVb59rc6hugi8ZZlz7KoCQ/
         wtHMrEZx+zfpdJ9x18c8q1QlQFrst3i3bTMIeboxNdJlssm/ulCG56cB+PvyYaCaEexS
         IoAA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377792; x=1796982592; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
        b=xVCyuySG6+gjq9er4o2VOkuW8Su6y8TxaBXh2LGOvHeFRMpgJC2EGVZj7Rfzdq301a
         tijVUZceAqLdLDq95OH2RHqs3SSm2wEl4g54MKb31ku5r4+wOi4WgYNhnPyvKSYMk94D
         KDTgbRhj+0Xowo/cJuqgyu2GjVlpu8+O+G7ILCp3oovrtkME6CuOx784YKx+tKRNE2Wk
         2igR70NQod+SOdNY63VhoKN9U2qvBgzTebK+oODBJz4rk13FkPXZJqCngCmh/Tr5h2hp
         uZ5cDMggHAcKWWp74WTOw8hSGxYntohl3WCZX5Isys5t7hVTfecMrfPVIifS/rSKpl7B
         mCZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377792; x=1796982592;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
        b=pU+wF/+IIDzYGn0e/+Kb6mcGEtDTQDunWaGUoxNazBJPYOfUQT0T5xJBLcbG+u6v8X
         /lfF4p6EOAHc1z7qh7C5ghOgDYmewCdYmQCFqzzIbEbT66cmTX3ykCO+4aa+qYZZ8WVL
         M6l+/WIEW0Cso6u1b/mq0e+NsJ6V5cZlvXepUZDxbi6gA9GDv0mAXIXn/hCJtL5bn38U
         GhXNc6OjBc9dC5iE/BEPUuaTpLNsr+SxYP7XYa+zScozAH2waU5PS1JvPoTqXsM+RQa+
         P5WY2djjvMsuozlSuALeFno2gdMwnUEOfUqH5tUXBPM9/rA57sYsHZrBnvojkvuDwG3g
         5MNQ==
X-Forwarded-Encrypted: i=1; AL+hErEcYnBRfOuFA+UQW2/arxFPKzRs+UQt5RCp1XqKirvGIWSTGGS912GBgQkimJLOiI7/v/IAaEkFPw==@kvack.org
X-Gm-Message-State: APuU4Z9UYCPE4EA7BjM2UPgZRVKfdRfqKnSbz7ZCYGaASL3x5gGG8eEb
	1HRjkVgKOs+hn/1KnozvPRYLl0MUlVL5ZOoEsmV2NYe9C1jcEY/z2KhtVyFIKKUzOReL0fXmFV+
	yUNIg58fRZcZZNYPK0Y3A0v2O6wAwhv0=
X-Gm-Gg: AZFdTZcfZk6xEJP4Xg2pJRK+49wgrBrdPFbD5pYJ34A+RlzTNMpQ8Q1IGQhqGkvqpcQ
	iWI2lK1YorSYI6mNEPRmApbQGC4+vlq13a/5F87JBhYm+uZuao2zEIphDYBCvyDXef22rHwJF/t
	q6YDRSyZeQPW6P3487/M+qXbVzzkuAvr7DV/8VqBDuNG3IvQnfF2J26C722i6jlA2mYv2rWwsdL
	gr9l2dUasfCfsEl0YiG7qMPDnuiOwgEWxRyw55HnzDzySPWgvQN1oI2lhrULsRj2xGNk8Tkjc5C
	6dIGGECJ4QVHq40fSDClUpH8t4LNu1qdqyEcltFRb0MNEKHh+bddja5VVuwraiWbtuO9Ll68Kqf
	Q+7NJsca3TuHlzXkA7ne0z9XG7+jsLeaomXuDSrIaMJTQewpfR8omdR/bPhQdLcULbuqI218Wa2
	7HL4HtAgA9swfgCPTMl4eVZ6TDiIg=
X-Received: by 2002:a05:6820:88cf:20b0:6cd:3ffc:acf7 with SMTP id
 006d021491bc7-71bf21b6d9bmr784488eaf.71.1796377792500; Fri, 04 Dec 2026
 01:49:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 04:49:51 -0500
From: jm5905938@gmail.com
In-Reply-To: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
References: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 04:49:51 -0500
X-Gm-Features: Aa3M54oOx5UYSuutbaK1sx-dJWC-OumORSvRl4QEPluFGAws0uwAJGgVR2HA1j4
Message-ID: <CANOyQmH7K562Y25BGjM08KFYsw3Dr_Y41Cw1VOQO2rELvsPB-g@mail.gmail.com>
Subject: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
To: zhaozhengzhuo@uniontech.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: hky9ypq1ckosbhggd6podom1gaqgwgsz
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C3CB316000D
X-HE-Tag: 1796377793-646619
X-HE-Meta: U2FsdGVkX1/TpXPxY1lUcRYFY6iPd0ghEuCH18bfj1uuw3WySyO5DeFSN9LsOkPkvgDUuu6hhopHv9wWISJL3YGPR9poK27ySiVDkzrn4U+nHjE5Nl4/dHMGmP87lOGry5OHxJySSyU3J4bQSQ5nz5ThI6TlPsoc4SPN5FdP3i03Xb8uFFS8jWmf2Q/HQOpuObUlRuTRrC9L6Do2sjS9R29F7Ai+eeN5JPDgpTe3xyaWME3lHcHYum91IIXddxGO0+GGQ0dZGDmnDuwxy5+oXebSb/l1rvX1MiVW5N5aNClcvlWxKgB22QZ9D+uqEd0QoaKdqndHUnDayvUQ+s8z+uVRbBi2FtVo6uBdcjdPyi05ePnK2jYVm9P/ZotHHLgFFnCR6c0/h48PgqHbUnMkyRSyChS0r8yWNHGaiU8WIUWJAaeUa6tMouCR8pmUyVm1QdDDigA8VcfNaX334/w9bAfbm7yqfql/XKvBvHZFgOIP8B6yXr8Ntgt38h8+NMneZrRKfCPF30JzLFRG/nKbYZByZnMX82NT4BeikljFQ1K2d6WiBXMfzsQH50DR0/aL+fDvlkXzY875s3gRlEiFCgO2LrkVs0qPOWS/fdCRIbwXwD0NUmVyFyzvcaM/GdIlTWlXWBS4ONWg3oboLZ0FtnGYATJejE77RDt28XpmKBeNizhl+ORI2Fdsqk864mlrsVxJEILBxTv6ZJSLDKgvL1JgW/b0bZBsxhiECGRohX7Z8oCMJjekMiczua2WFKJ8s5RL+8ysaKx8jgTn7DyK9J3JSkIN9nB9tpXrQv+WhN17HXRDPK1AGenQoT0YcZADSXgIIy2wgY6+Aq8riGAULq47zo5R+iFNA+XFPsOEizlgiw0Ph3DTJeXFyAfmmi+a5Qot1jS/9VZWah/Hr+OeIo8rdORzinxQBxCnhBWgMLR3gnTl8B+FVtsz90ygSMbPUJRjVXftKt9pVdMcWQT
 y40JPH40
 zfNvl9XHEihutYipi8l7CVNIp7v/ODAnnXo62gorfd5RZ7k3OkzWH43/9FtiZk+3bgdvZ/XMSFT5ygmeewPkCtoh/xRLNTVoCM9HTYoChCXWynkDPu2vgjZ9Bq+EZZHPGjqgb+8CUDhAPHWkq5byrq7P/T6VZgLAOusn7kvaV70SN7QUfCwkqZ1itsd2n+E9VLR2H7dXffRQ/c/8u8e+BbxhuT7ZwpAT0YbhCGrWvZwfLtp5sGwbEmCzj/tEDsFLfx3mFU60TDd3tahA4rtt/Q8E9H3MI7G2w0W4ThyjgemMKvaNJIiCZJu8kMuLUZBlAaN+5t+mh5S2573OEGuHxVnWfYcDdHDv3lZi9AjEPv/g6jJrRQ3YQANurdcNOTLVOeMJbA6cFzYCI9JiRArpiUX9K4qszeq8xO0ovtjKZYvoj6zAKUR0b9p9U5vJISqnR37UAVp4x4FGy0bJEHgGsC6is6bIHqerm2zMazf5myKDyCVBq8gkdJWUXbyz9Q5LaA5HJdOyc9lEY52KnkZSXJgRDJRRqMHLQOTDl6ZtYT+Rkrmpl0n+Nlbm1Sk8TJvECCfNqG35PVPWj4Pg7SNOMTlrp8MuA9zPORwzJWC97t2NL7UFIx5jC5tuelnxMPZLGMVrfyv+k2ImqEGahF1BJxySDRU1UbWu5CC7Gy9TGBJ0M3RqF8Rqkyzca7/wya7f6c8Z0Ksr+BrYMJALDZ8vEip+uiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:11:28PM +0800, zhaozhengzhuo wrote:
> Fix typos in the DAMON sysfs selftest failure messages:
>
> "invlid" -> "invalid"
> "uinvalid" -> "invalid"

Looks good to me. Thanks for the fix!

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

On Fri,  4 Dec 2026 16:11:28 +0800, zhaozhengzhuo
<zhaozhengzhuo@uniontech.com> wrote:
> Fix typos in the DAMON sysfs selftest failure messages:
>
> "invlid" -> "invalid"
> "uinvalid" -> "invalid"
>
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>
> No functional change.
>
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> ---
> v2:
> - Quote the full subject of the fixed commit in the Fixes tag, including
> the trailing slash of "admin/reports/".
>
> tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
> 1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
> index 577953ee4e63..c8e88b6bef54 100755
> --- a/tools/testing/selftests/damon/sysfs.sh
> +++ b/tools/testing/selftests/damon/sysfs.sh
> @@ -516,7 +516,7 @@ test_producer()
> ensure_file "$producer_dir/report_type" "exist" "600"
> ensure_write_succ "$producer_dir/report_type" "user_report" \
> "valid input"
> - ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
> + ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
>
> ensure_file "$producer_dir/producer_state" "exist" "600"
> ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
> @@ -526,13 +526,13 @@ test_producer()
>
> ensure_file "$producer_dir/addr_start" "exist" "600"
> ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
> - ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
> - ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
> + ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
> + ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
>
> ensure_file "$producer_dir/addr_end" "exist" "600"
> ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
> - ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
> - ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
> + ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
> + ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
> }
>
> test_producers()
> --
> 2.50.1

