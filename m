Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9719606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF0ApMzr
Received: by kanga.kvack.org (Postfix)
	id 0F2EC6B05BD; Wed,  9 Dec 2026 01:41:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CADB6B05BE; Wed,  9 Dec 2026 01:41:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFC666B05BF; Wed,  9 Dec 2026 01:41:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BA8D26B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:41:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 54F001C356F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:41:05 +0000 (UTC)
X-FDA: 85523497290.09.F795F1F
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	by imf26.hostedemail.com (Postfix) with ESMTP id 66322140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:41:03 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gF0ApMzr;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796798463;
	b=N9553eBMtSYGgC+r48qsSDiJQOcxlXX2DylGtsAA7CHYj+LJofBWGmBCEoch0491+a2c0q
	igvMmPal6klgLB9Yk+OL8VagogRBHJ3MQvBPrmNuY9gI/3LRjmoSpNjtT86r36lDjKflNU
	s7FVNZsoyUEC0XpCrPkyohGsNNF8PKY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
	b=ST7dG9T7d1J5J2dSQCFEx/htmC0PDgPiyw6omlnfnww/WJyPxU6Z5pVPLKpw6LkJwy5WhZ
	MqdsZ13/cq+WE4obLV2G8J5WxpHx3BbKjxYkvk2I3yGDBfPh0x0YU+rYiIuyEi2P/jEad4
	n/j+IxLHXfIwqJ57aBRhdeh+YhCYqXY=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gF0ApMzr;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8643c9b869bso202626a34.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:41:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796798462; cv=none;
        d=google.com; s=arc-20260327;
        b=sGSzJSGePmOOWQAoCCcZGp38udFxoGvD4rAInX99/vZCm/pYP83G3Yg5qvr8FrT8Ok
         YQ85rjSiRfMDnh5MJc2Ztmj7ocJ02AbgdHcI8Owp36FWD5jEu4/7FduDBWpLIX/34ooP
         9nUSK6Ly4ZuEHhATDO6ijyOH+a3XiYHcOk4oMgqWpQiTDVE8W22ntWM9M2ag+BXqdfXu
         wQy/ZM9I8XOGP5bjAyhVRospCfUnd4JNHfrOpC/tZ5r6LmhvzXvUFeKdt2Ic0w/4jkGv
         Ri5wX+kD3xscKfJOUUiwVxOXeBC2ZglEKX0v6HRKbtTQQo/fDK2nGZFGzArQ3553XN3b
         akcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
        fh=TeZ6TSKKNiadWtE/N+Z6q1D51tslPcGSgW8pqUJCWuI=;
        b=aweF9WgHIUl9eBUOROEz0VkLkCi2euNKy2ak0/V2Lgh8/wAl4Y2erdd795GKAooZrF
         t17uTILMM1Ygw3H59SfRiC87AzMCcD/Us2p71HNvgI1B6f7ilmeb7ywZcGbE0siqRYgB
         HokbK6ergy3tEYpHaBuPdC3/X24fOO8CaJOpssOgobBE7K0IGp+KZwKg7B8/Z+RKOwlq
         JXzpQGLUtgjXYOk20xR89enckBEQoYPkJJ6VEY5FuBh4t37plNDub5jiMgL0a7G5fvt0
         O6Jw3l18cmvO0hVOQ7UtWQp+UuNMNatebhWhc8h6iPfLHpSz7lyTSuZVwth6l4xpt0Vg
         WHCA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798462; x=1797403262; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
        b=gF0ApMzrtGU1qc5USIn5VDuo5LgXlxqbcW0g5H10+LDlN5WdVys9A0W9JZsbA5HOwy
         sCOcKKgzkxFsKRcYXnrAj5q74IMXpeJ+2VJthOIQp8fvoM5/jfhY3swQiWCd0DltVVCV
         np+UA/kIFoUPYFqSgQJNX5Nk2nD4g3pFL6skXOXfDmHS89CuvByjnedDJeTssRmoiyEo
         Z5DfOzyttixIneurUVOHGWfSbH3npRwqmOMdAMNLJDVCqQdXb6//RLBZLiaWnVApmlKe
         8NyCtInGhsH4NzuHua+OyQDW86Wrk68vGWR/8Eg66DAUPgf6mUQKjrafDgRhjHk6qj0N
         5M1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798462; x=1797403262;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
        b=qjJe1iZap8E4yepH21e2IATdAUb+8W9RsUUQXUEQ9l6ztMSgLM3OC3TbHUFDr33Ary
         wrTUGSwvppVDaJoBttgsRRhOaO5BZI7VO9E+8LOW2/z+pQRWWaE30Ha9DDaBH4pBv9zn
         1+Ba2+JnaVcoPYrOAl7VxMLwG2O5pfDzpYO/bXc08zqjA61Ss/jWQmGXQHV/liQ6ZyGT
         36rQ43Jft98WCrec+nAMe4wQ8SoaPuZWNE/pBsZsh6pHyX4j5PXtHQD0xU8vCaFQVYXX
         Xt55JmrDe7ptv2+oslGJpLcihcpEiH4E9xr8Y4IMMHrpnA6HCW7BwUQTqo+q5rQxjq83
         AZOQ==
X-Forwarded-Encrypted: i=1; AL+hErGmFxUQL9PEZ9kF5QfqoGVNQRChFy2rH//UPObh8U8FiCubiKUJ7KNOf+CDPbOR7qwgFmfEF6pWWw==@kvack.org
X-Gm-Message-State: APuU4Z/o9bm5VNac/vEIcJxKaMrnWblOViqoKJi4j+xjeZzctReg4v/a
	EN6CJsPAat50SiUL59SAR1dHyZpm/o5bhgoEWvRoU4Zyi269TTpW72rxWTWUUGCz3CLen5JnNUe
	gVKaJ0t2lRpJImT7TBZFzgJWZdvaKpBmCRXHtfWw=
X-Gm-Gg: AZFdTZdixRujqKbf+CfB76Axaw87Z9cdBEPPoB9MrznzGDDOasMQFJWS/JvpSRUQGEa
	2/p+2Qp7oK93HyggS43AFVSP0s/wO5FhPIvL9U7PhFZRmMvdF8ppOlVpEYIFH3Wpdxj7xP8uzXB
	wRtF8vGczb0No3IDLJeihE6nJv9VP+iOx384Zq78/zSZwO25KLGIJZiExno3JigJySYrogmA6f6
	+tZAvNmPeyU1mQOWRmBdF3Sh0uTsHu502axMx3hQQG7IAeg+gbb+zCAAZIpS1pYJue6JSLj4NHB
	S7rro1ZeWHlvJEQmtOMttUnA7jIiDmh6ZnOXiddDbsulCly//GRT4mNknHmFQO5RR8ogdgunmJi
	xUwAFOKkSLqlQ5ilxN7DVWGoZRbWuk/BEA6R6dO+t53MrQGeDep1dzOqyLIv5dIHI8S2r9rnpLz
	igpNYm9MYQsJBPzYsrSOgw6jb4cgM=
X-Received: by 2002:a05:6808:bd4:b0:57e:dbc0:270b with SMTP id
 5614622812f47-57f93ea6d65mr1356709b6e.59.1796798462326; Tue, 08 Dec 2026
 22:41:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 22:41:01 -0800
In-Reply-To: <20261209060155.291104-1-liujinlong176@163.com>
References: <20261209060155.291104-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 8 Dec 2026 22:41:01 -0800
X-Gm-Features: Aa3M54pgXOkBC234m4OVf4OnLkmLb45WblYmvOHg_lSdJ99vSZTvr1na3vYLyQI
Message-ID: <CANOyQmGMiK251+LDD0CWf7mOt86QkMa0WW9vj4h0gjOhrrdXMg@mail.gmail.com>
Subject: [PATCH] damon: fix typo and whitespace
To: liujinlong176@163.com
Cc: sj@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org, 
	liujinlong@kylinos.cn, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: mpyrn15yas7i5ib66y1bfsg9x4676wnh
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 66322140006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796798463-826214
X-HE-Meta: U2FsdGVkX1+8xb6kweaNU/TPa1Q0Wmn0HTBmdM1evGzEPe5sU42VBCsDi2tLEpWhNXtIALUcSgitfCcavZc8VB17hM0Nm6mFR8hlCHI1asAJ0bcDrzCUukk1zTyrGBfT2tbh3rmyOneARMsSUTr4WBx8cKoSmBNeuZUkebldjcBCny0mOB8M8bhIsNbkL3oHvLS7RcH1xkIGJfqzvO7Zk4UDREba4lYQKVPuvwdnYVlgmSDL7rT8zpnEj2H0jYVDT9Hs+Thf1sgQ6+RilQtI85ovb/4lg22TjbLNGaiVW++AYmnjmGlTvXVDmWr+4ttYQ2RQ8UnKL0OMFuiIeyZbwcWqzjINiIDpHF904ECH8HYmEgXvNwAba4g6qhY0XayV5W0eez5MrUShz9S4jM56BWjtHAleNOLuw5CNsrJsWLwZBXkOx9l4H4zv1IyH722P7VQgYpDuyPtfzO/CrsiW7rKK1Fai9L4Dp8g0b6y61RgZNLsmh5eH1bjS5VSooh8E0jW5K/RM4X+TCY7n5d4lrEoxUD3zv3qSWRRFQ7RSpNoYh0Fuav5EKcECW+dTVDYJ8Re6MQeJo8Efj0t9KO4KJG/06R+NvJ4fpUaddSWI/QepUgu2xPzbRswg7IHeVsZnV9Bb8Ok4EzJOaI1ZrY50htn8B4WFwy1BX20jXIZsh7eH7+WDlZifKz03ifGEV0CeD+eVWm0uzu9j5bia9T/NM6Z9r12H8Asa7Pjy1iM9IUVAiz8UJkt9/HcJknNtX1aRsLShP56X7O3vDVP432YteoY5UFDFJX436Y2QYVWX8LWFZAjODxn3ROblHPKte/jr8lMSybA7i/ej1gXOMWCVziGjfEPZ3A3QTyyu8z3RCfpNbZbbW3tknrYkVbj/tPGqHK7MBxVhbYzc2MYmiTnrl7Q5uMGo/pMFfuXQ4oiDr8OeqPXq2m/TaCFexJLXiwzhB9IOWfc4Sng1r/xnvO/
 SA/ky3ZK
 YpbJQXNoJ8UbQCfTosdZjoakdiV+kuqTkzl36kZC8B1tDdvgcvuip/4Oz70q7McgxKOaNoOVDCCKdXYPNnWX4uLs2yOlxPskcZoqctxwVmXbxJbSkMDjXcgbrxGWxeuDjf5XVrVIG2A7xq5gDEOG5Hu1jG0OmipVPSUYVFjTDU6q81bYWLhbL4q435uGIpr4JnIWZJA9rsw30pKiPttpt1MuEU18JLL1a9uZqxFXADtIzQfQSdSZu1IFN1snNb2Rd/+Mx9LLXnaI8d+AVB2XevZ9iz2T4hdr4WbU/qxLIAfA7jjjfJPtv8GP4Vdm6qXPhQIY5Oq5IMswoTWzNOJ2Em3knotf7UsDijPYVBWguOBcXc5dA6ZqQ+I4WLV37wvQn2PY3hM/wiyPtYZYQcguwPrf6BRuzVVaOCCvy2VGkTKBqSOuDj9VjljVCSS9U6NzgRH5S68pZ+LCqZmVrDiUbF44ny+HDLA/8w/lLQy75QWm8Mcf2jwaXrmFNgtsb3WjQHciWocB+A9AoNbfMFNHDFBkewtOG7gLHe2q6WJvJ7rGvM/Tm4lt55I89njU0CnRejKIhgwoCkuuNkmzRWkFpGreSmSPGwBfoSX9DgivrtMGO9AzwhEfxZ4OXaLlzDRBFs1rt1EZcwFt9Xr1FobFdFgOWhqnKu/qMuMZHj+GI+CyS7uxqPGAE7Dd1OQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

On Wed,  9 Dec 2026 14:01:55 +0800, liujinlong176@163.com wrote:
> From: liujinlong <liujinlong@kylinos.cn>
>
> Fix "Enable of disable" typo in DAMON_STAT module parameter description
> and remove a double space in damon_probe_hits_mvsum().
>
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>
> ---
> mm/damon/core.c | 2 +-
> mm/damon/stat.c | 2 +-
> 2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c33..a6a356716914 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -354,7 +354,7 @@ unsigned char damon_probe_hits_mvsum(int probe_idx, struct damon_region *r,
> unsigned long window_len, left_window, left_window_bp;
>
> sample_interval = ctx->attrs.sample_interval ? : 1;
> - aggr_interval = ctx->attrs.aggr_interval ? : 1;
> + aggr_interval = ctx->attrs.aggr_interval ? : 1;
> window_len = aggr_interval / sample_interval;
> if (time_after_eq(ctx->passed_sample_intervals,
> ctx->next_aggregation_sis))
> diff --git a/mm/damon/stat.c b/mm/damon/stat.c
> index d90a43becadd..f6e6c4857ff8 100644
> --- a/mm/damon/stat.c
> +++ b/mm/damon/stat.c
> @@ -30,7 +30,7 @@ static const struct kernel_param_ops enabled_param_ops = {
> static bool enabled __read_mostly = IS_ENABLED(
> CONFIG_DAMON_STAT_ENABLED_DEFAULT);
> module_param_cb(enabled, &enabled_param_ops, NULL, 0600);
> -MODULE_PARM_DESC(enabled, "Enable of disable DAMON_STAT");
> +MODULE_PARM_DESC(enabled, "Enable or disable DAMON_STAT");
>
> static u64 estimated_memory_bandwidth __read_mostly;
> module_param(estimated_memory_bandwidth, ullong, 0400);
> --
> 2.25.1

