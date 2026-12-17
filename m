Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92D5E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFmzQqsB
Received: by kanga.kvack.org (Postfix)
	id 5FA706B05D4; Thu, 17 Dec 2026 00:51:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 583606B05D6; Thu, 17 Dec 2026 00:51:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44B0D6B05D7; Thu, 17 Dec 2026 00:51:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0A2E76B05D4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:51:07 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7A26D120203
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:51:07 +0000 (UTC)
X-FDA: 85552401774.21.E92B6AE
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	by imf31.hostedemail.com (Postfix) with ESMTP id 86E0220006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:51:05 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sFmzQqsB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of cecwxf@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=cecwxf@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797486665;
	b=8MDbcLuEicS1Wb54aPZrWmgQNAQ5Bs3x8T5whNQZ2l5Ir7H0/Sa9AOYU3fEKNWU91pXmLd
	jT8TNFk7jnQjVLKZAu+gnmYekPhxhIbNL8H/o6onboj/YwhhStbGjh9z4u3gX8Qo3BByY5
	Tqt+94M5RtmSh5OEgw4hQa5/LVeYwpI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
	b=EpqfldWugbXslnGho5Ut1WFVsNPWhuP6bHn1hjzgeV+DwsVp0NFHsbd2Bl1gRu4YQ5r9dz
	lCVOsaizRQyBiPDo86P48kaLfl5rW0+jRk4i/8SWSqJa1APct1Qb5QnvxvsEyFRfD3OC6W
	aAgVquGTV3Do0dkgliZ2nVGNIollJw8=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sFmzQqsB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of cecwxf@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=cecwxf@gmail.com
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680abd73e24so69993d50.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:51:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797486664; cv=none;
        d=google.com; s=arc-20260327;
        b=jkYWUtNy5zitofLAoScPphbse7KTYBM22puSI2DecYPFpHN28lyxORK1zsEkxZayAV
         4LDKMngRceHelhfOPpanET4Nuq0aBZLPDh3o1GtDAz8ftKIN2XhL7vU3hwcjAePghHlp
         +63GuPmprr8s9cAfbheAIezkGc9/8wqV7Zrp6SY2zzQ4CGQgcemt5bnByvky0LMQYl2b
         W49cWs6iW8eOHuhJSiZN87/ixEqay6KUfp+Tuq/l0l10gLNfO+xgU0IRQNocbv6Z0Vzs
         TrnzwIILG1k5KkgTCy69mToiFNE4NW/zKi7KDQuS/OKACs8GNWPTv+b8tYZ5B8/RLLnm
         cjGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        fh=CMSqdfNUfEFtvDVcI12WSGaREz5m0S/MES/yDIUm07Y=;
        b=T68RNgUqm9tNk+JiANdK/JSbeeq5YRlvuE/rvbwahRK0EhrhgGdP9ujtAeZb57mqlE
         K2hmdKzeg+XGyoKJE8UmsCgzraCtvN4xvZE5kme/tVdg0CYpbpEE7Tk0hn8m553PDicx
         sgJV4WBisfD89xVsDTeWOG0GYyKgi7L9caXTffxiIzoYPdSOjctaW6Q2nwyXYsLnu0zv
         SMri6GkftvOW1bjDfItA9aBTtCC1bfU8DEvetACDaTzkDvAnv4Jg8CLe3GbeC5pQ6wHL
         Cu2QyPwYbfsSF+oENWwg5qdkAZIpf9j1gWury68nqRIYMBV7ZLwlJLIogxYWnUO5Kxgo
         7Q1g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486664; x=1798091464; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        b=sFmzQqsBxVF5hGeULGvmOtU2V/+6MfM++91CSq2SYhddsnwwlfK7s4EnUKvmsrgdPK
         ZH2LZf9KiMKVQmvjjzsOVcLgS1DCGp+1VId+SNf6a7bE2TdylR5Hls7NqRVnOyjTU8gH
         KLoTWcQD5Czx77NRqy+ODf1uOtKdspPn6OlrdkiDVYiZ4+ljzwA4gOwDyg9aPkn1BjMs
         kjKM6jbkb2KqxQgeKWGOqJPrQ8mXjKF3+NEQHgIwloUzxo5LkoF+UMqqhdv2wHsH35n1
         +5jYbmb329l7Jfl20xKYR3nbrth0TFR1jK2C/mkn8Kwi6+86meWOpT/pOQuBG9mUFKbE
         KG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486664; x=1798091464;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        b=K5p3BBmJ23HbwCkwkptQe4L8pFZYiFfkmitNZ0Wgy/RpVWMURT7cXuZXbpFpQZoX6e
         BuzkX8XXggI5aw2l294f/8HrMllCwPZkb1gZtkVotdYeSjIHb6fJEW+qhKnPyfsvSQ3G
         oPLnNWLvDuaPb6zjDEV7JycVvC87pD02R31s0yCFaIDjaHrKqPMLJKmdKAtrQ2zakSRu
         PS1DVFC/3YOfr53VZhjy1VAleESwh7XtAGE9ycSIAi4QuWQeQdzf1AAUleCwRvu9Pc+L
         GdRJoSJ6JiGqovaLfwZ8/vver9Fg1iZxIyyeLjeLlBYRtxnKdcn1U54l4La2pqQoVON9
         KZ+A==
X-Forwarded-Encrypted: i=1; AL+hErEdH1qu2fiZhG6IpWL0ZltO0PqULw7O5FQIrPdql2OKV7WL9mI1vIzX6DbZrZBdsNX7Ud/l8eGJbg==@kvack.org
X-Gm-Message-State: AB4q+uGTqYGMzvZs2CBRmZfJ4kG+Of1lAtF1Ufo4Jpqd/GqO7yDnjYhx
	eivLPTWM+L840IipI/np5vXAuE3Ty/UKUWQ0mAU92LvUg9eBoU9Xj86JmbKwA/e3AycNS36gBkI
	19Zh1ltgy/Q6hmuUxh/I74otn2A4jS/g=
X-Gm-Gg: AZFdTZdZ3gOBUXBxb0fBgUia1HIFSDGsWKqoQuAA8BeWGFnENBF0plZOijmIxERNoPD
	XyQHi6xje6QoV/ocBV72MN9KsV3aZZfNbtrtREfN6zRUOeRgYxy1B2EBGAFJTTHrGiRwq2y5o+6
	oYjq9iOSaNvyS0FqkM86x7veYazmHmxueziQh59EmY8/1gzPHwFfV9+74p1QT+dgRVO0tsbqXIC
	CUigclmFo0REzJxM1kYlxDNjt6MIbyxdfXP7Ol4ZxOci1Dysbqu+YPGitr0eWBMiN2f+xIxezYi
	Clvh6JdBecw3C7f2p3BinLZbbijqch0C0xns2QYrl1G7lDYnnOz5CoF9QQlggQBqw8NUSV4lzFf
	OMhY2YoqTgIUoAOuGra+J/jtCEWwEu0eotKNX5HFQ5sDzy3FY3rAfj9bz
X-Received: by 2002:a05:690e:1202:b0:680:c374:8ea0 with SMTP id
 956f58d0204a3-680c37491damr16324d50.1.1797486664583; Wed, 16 Dec 2026
 21:51:04 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 21:51:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: cecwxf@gmail.com
Date: Wed, 16 Dec 2026 21:51:04 -0800
X-Gm-Features: Aa3M54r88dWou5DMv8-61JdOGBA-7rJLOm3obQrWKUHu0GoqOpnee7BRfTCrocA
Message-ID: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
Subject: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: sj@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: fyoxnxnn3un7i3gbtn3tkx3wzb3ixkmk
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 86E0220006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797486665-130392
X-HE-Meta: U2FsdGVkX184FoXux3KfUgukuSyGhceLllaWXm8izHEcn9f2DxL118Tss6GQqGb1fuJQ8WHlPE0NsEl0qOdeRRL95JDt6bh3d7CchlE6oLnl5TXxKTvb0rlxD1TVSQpuQ0OHBeG1zQQDzb94o0I6TVtqgfkqLPbKkZdWrPB+GfsELAXMYc3gfxfQVbYglkx6z6fQYaa+y0zL7GpbN9i5yxrVen0r8yQgY5OwdAloC+UdMxKiODpbhzmnfSetzSJWDoCDiVVG4GcJKDFlrwdUjW4Ry2lKYGlqwATzXRfVKscX0qKaxd3BB2woL1/wazODMgTsRhvYo12k+XPP1+vRGp4tYXnQoIWXJLR6J2w4gY5/aEorFHuOF/kdW2YbFHBjnkFd9PmwJkFTr50Rq16jJ0WNkU43kH1czIJiDeY0J42nizsGFa8hd7wkcTph6xkmpQ8/zoo+gfGWKK6nGrQtF/okfjj6UNXHEUp+G/DPjGpGgQM1j8E15KJofamBZX9rIpAC5WHZHPZRWcjt3nKLpT1jDOx3JXCRgGjVNdGUnpsm9Rl6KJHEBgMJN2Brj2egaXLQwN+aWpgliy4XeEq4eOtmRtXbOFiZPw/sWZIF00QPxx82PesXCN9Mj5/NaG0WpB+8CaWg0lW4d3lHT37zRKMDaD6xLycIISee6m7yd3uaaEswmUq3Da4ERLcxYjh1zF4o8ko+tOgLG23X3c+/m9aFt3NuUT+qoUx7zR1Jt+kWA8PKjHjaic3CsODIYrUkn0d5vx5sL3GMU+n/meVIgSs1QJsnxDMbb4YJsA+tLncwQECyiCsKt6vsoSeu6uzC8JlAgIXAXpCKDxDyteEV4HdsdX94zkgF5RwOUfm8D+95FrJeaJXS0VOSW2DU2jKnrUGocTdnUMuDo+0qw25wsZHT+T9Wk7ZXwzcW4SQN5IzxhK4uM6ogrz6oK7SabpFG0tAAtc81S73nZOSehpr
 cL71h3S6
 IRhkQXW/aFUsQvDqk2JByKhcvkZT4njTUjfaNZO7z+M/vERng14oNVwqVtg62HSF57eIsM84Hu1aQbrHrOSaxIaIhl4VPI6nSplEOojalgfl2/DKYoCQW0CJO/NquHUAj2Gxj46+jVA4xCfoXG16OHT71xqg4b75Zj7u6GndN7PDhhXgnnwjUw0qUFiuKmAAjczws9pU3Am/A4HzNvyuVStkTxlVL/o6OXVks8v6cOJVuJzwGYk1NkAsSOhgeZMBk+UVSWgqwreATZ2GJoKjoAWWNevXieUqZ4AKvE+6r3TKuoR9JCXayytlRDo9pFb6Q+rYfGmn9rSp5bDocaFLsDXrDMfXrCR5CtBSymLIyfr0uErwE26ifDPmkAJ9aFIgoiVtoYRXgqezPU990Zs1mTdTPnAKab4+Kv1GGd4Sxdh4KQMdDUfocF+ZIok7ufPeW4sLOr/CFTkGcc0U/caoKrkqIpFkr1zzuYyMPKouP+VgcGNVhpZeRVm06xNCvJMsRihGl3jLqihH6xS7vOjdY12PYWz9XkdI+A0mlS2uZZrTGEI4GM1TK6irgcKcZZY7pTq72CJLVB90INCOtXk6b3XAV8cVwceqVV3UWtJJ2KeVGmjL8/uuQKY17L6agBxr8t0+K+IPRpk/YGa5pphxgfBpD4DGX7WI8dh3h9+ZbEEAXa9epiQiiAiPynplFn+9unzeYxygSKJFXqjccKoQXHG1YSErGon/5wNBAvLX2FRowYYU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: saiph.wang <cecwxf@gmail.com>

If access_memory exits early, the test prints results only for the
scores it checked.  Warn about the remaining scores so that incomplete
coverage is visible without treating it as a quota goal failure.

Signed-off-by: saiph.wang <cecwxf@gmail.com>
---
Changes since v1:
- Warn about remaining scores instead of failing the test, as
  suggested by SJ Park. Drop the workload exit status check and
  the Fixes tag.
- v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com/

On arm64 QEMU, the normal workload checked all four scores without
a warning. Replacing access_memory with a script that immediately
exits with status 0 or 1 produced a warning in both cases. The test
still returned 0. Injecting unchanged quota readings still triggered
the existing failure. All 51 DAMON KUnit cases passed.

On mm-new 4e808629daee the same 12 of 15 DAMON selftests passed
before and after the change. Two tests required drgn, which was
unavailable in the guest, and the WSS estimation test exceeded its
error threshold in both runs.

 tools/testing/selftests/damon/damos_quota_goal.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
b/tools/testing/selftests/damon/damos_quota_goal.py
index fed033a0afdf..c5d3dbf29e94 100755
--- a/tools/testing/selftests/damon/damos_quota_goal.py
+++ b/tools/testing/selftests/damon/damos_quota_goal.py
@@ -79,5 +79,8 @@ def main():
             exit(1)
         last_effective_bytes = goal.effective_bytes

+    if score_values_to_test:
+        print('WARNING: untested quota goal scores: %s' % score_values_to_test)
+
 if __name__ == '__main__':
     main()

base-commit: 40075f344d27515e6d6b9ed54e22d6b0de0d0b66
-- 
2.43.0

