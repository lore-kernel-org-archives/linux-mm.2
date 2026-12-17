Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75C5F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 02:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KukYn7WR
Received: by kanga.kvack.org (Postfix)
	id 64DB86B00EF; Wed, 16 Dec 2026 21:24:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 624E06B05B1; Wed, 16 Dec 2026 21:24:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53ADB6B05B2; Wed, 16 Dec 2026 21:24:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 31CA86B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:24:27 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E364C01B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:24:25 +0000 (UTC)
X-FDA: 85551880890.02.C29AF4F
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	by imf06.hostedemail.com (Postfix) with ESMTP id 49EF1180009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:24:23 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KukYn7WR;
	spf=pass (imf06.hostedemail.com: domain of cecwxf@gmail.com designates 74.125.224.45 as permitted sender) smtp.mailfrom=cecwxf@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797474263;
	b=rqKpIkIZNsty8SPQ4FtddUNJMjeJI9o4D/wVo6FMRXdYPlCsMiYIKq0KkkmZrecrq4WFc+
	zA1kgBTNU8b4rTsMcNzJjFRWt2KlM4LUp+YP/ixpdUB/q5Ws46XqpXuLilMUM7q0kp+gPM
	3Z5Td2CZnY1BxRbSDjkZLEqUcCF6P1Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797474263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
	b=uSA4UY2u2vS4G4uZ1yJlszTO3+X86kf9PpI1yQFYXpRQJCJp7e5WPIAPChxzSPmQ3erJ7k
	Ysxy0DmXtTX+w0Ggwj4VFLH/igY6zMfAUNn6qoD0douyhoQTW1kkBTEph84/49PwtcX1Bl
	R2s5ZGPMR/PlDuT0XdQMujRNw4ln5EA=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KukYn7WR;
	spf=pass (imf06.hostedemail.com: domain of cecwxf@gmail.com designates 74.125.224.45 as permitted sender) smtp.mailfrom=cecwxf@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680abd73e24so48224d50.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797474262; cv=none;
        d=google.com; s=arc-20260327;
        b=cUn6iM0SUYBCY4NM5YMr9/FtG80Dc9mWW8SGXHnoOls6eScVG0TtOhxr42bpU6joa8
         V1bs32mZZ00C6CHWEkF2U3GD8nf7GPhkC49M0I7svIzKgakBY1oK36KQ2HcFve5aSHTx
         kVm00C6Crd8Dqn9/Bhj8GJmDAtehaQMUIisND849GRxwXqdXlE2ybWWFjiozdXUrNvxi
         /HU6uG0hA6mGqzNh5cliZPlBywqTlB7qeriabdPdT55a72DZBHg+RUOUdoFmDtx1g84C
         5QFTMmwtqA2wrdhXsuQLNKTKujduuT3DQwMepjbvbWpWCY6oBwMO0j3jchHfvQLIhAzf
         m0hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        fh=NwgMaaZk4Rke8rPzFzZLm65be9Whhf/riSB4Yq+QfiA=;
        b=iSHa1blq1uB8/2md5+FqF4YycJc8djz+/bkowMSjIWnqyEU8inE5WXBno4PgrOU8Im
         e+ugk1+lto4JZh/10396EBhy/Fj9UZpIIqv6ebLgeZ0YOboDnK4pBPlGuVWblOVJdJ7K
         dT3KNyemNZag7oOF8A076LJGxz4eXJaTNwcLd0TobE5gBuGcmI7oRg6sJ5XFgGsfweGK
         Zokikl3wH0ChznprE3oXac+V7RYFfM3SxwFe6z/k47YdH/vSodxJimIN9Cou79DddBwb
         l9+jhThB52V8VJnN7cO68JskZ2FwLfBRAJIbJOG6gY00niTfDZPglxMPZAGMrPbUH8Y1
         XA0w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474262; x=1798079062; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        b=KukYn7WRV0qS+6gyAHIrn+rW8mcgU+sUyZj96ylTALcQu72DaD2oYimo07ZOgYJ2sz
         3ZAOTRPICRRGfl3zHROtv1o4GlaQHCew1NPL17OK2Jjo2QPrFZg8ReE/NUYIDQTmzCdF
         CJgVAKHD3AGqZrOl4W4mBkP3KsStz3VvALccwR1NvOJL4vp7atMuemPCn1d7VOhevcrv
         Rd8NOMTkLMYMx3W2TKSmrZ6UdQ+9wXDbkHAb3cgP/SCU9VZLx81+Tf0n1cyeEHYooGsX
         FY3kpDOCvpsDAV2Dc7p1yCzOpwOtP3IfnsBCJf4OgDu/1yqQKVU3cij8w/WXyszASdcU
         U8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474262; x=1798079062;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        b=cO3OQDlLmMCIU/HwN6asKYuIEmUAdpM2lqhemp5nxxnmNOlVwk2mpn3LXthxH8TmQH
         oAPuiOWuM2U/m58zDTSj5MpFDi6woYVavHptvi29mP9Gekmsx4cnggzcaYWypnsYcip7
         +LdtBlzEYT74vlhvJGT7328aZQtnxZQx+oJGad6z2z6iXgu+Wuso9l5jzjH5qelCkfRm
         zzFxFbmI+6qu2jqyR4FOb26EN6xTUUTUxc+Sb4KE1UNSF0P66R1meI1Pqyz0tvM3z6Je
         kgOK7hlufiiRnLZkoj6XuzA7FB3kweFXwtT4jPo9sCMIHEgGA2VhTKG7CFGBBnvojqEv
         ZoPg==
X-Forwarded-Encrypted: i=1; AL+hErEsdpYz1vWFsbt84yv0JdRxvUMcqlAEjpO2E5cfXo5xRDyQL+G2j0j0r7ZgvnetFs3MxK0adzTH4A==@kvack.org
X-Gm-Message-State: AB4q+uFLjfQC1bZkGU4I4VvY0R9WpdKYLva+fR73ls2eD5oSqPtC9Ac3
	D+rtXu7WZtcgT+MBIXuMSoAaxbNIade4jN83DkmVle+m9Xr0WZFvNTWu8TxbIYn2Myb5jA6B+3H
	ecoPqZ9nclcKunxq0yA11LMhKFAG3S2I=
X-Gm-Gg: AZFdTZfs2A2mDM5GrcQCo1dIt2lOGuUNuth7rWM7OCiH4Ggw4PNq/45njIzd0IwlKMY
	dmIg2d2Qg2R9Y2lB3Bifp9POUCUzIJwbUUHodUuJCveD73TvgO73CiGkj2Rpcze/9TaNcr7kMN2
	UXn8O4QDurqL+KngHOeWFTRZxeNGtUKCW5CpyCXk/OVRtXLnU/M9a2fps0Td/NOKApi3GS5sEQA
	ebomVrCV7rCIoV4gd9HzL0Y+TpcdcdA2sl1Vzt56SfMTAlUBC7YFqymA8jRsHfPQqNs3FI/+p49
	5J9giuxZfbO8ny3HF4rrL3qLDC2HfIrxHrJbanEIeXbBCuxaH7ldg5Lhem4QgB9lLXOHrHrA2x6
	Zo0bE+JydRglA+dj4rwY5HDGm1HJ94v5BRgzqRLoDYUxezoutbeR+Z5B5
X-Received: by 2002:a05:690e:b82:b0:680:6dd1:5fe6 with SMTP id
 956f58d0204a3-680bd62b465mr305062d50.4.1797474262047; Wed, 16 Dec 2026
 18:24:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 18:24:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: cecwxf@gmail.com
Date: Wed, 16 Dec 2026 18:24:21 -0800
X-Gm-Features: Aa3M54qUETb6d_4_dp32m3LykVCHfq-Ew-1nA9OkVmzZl9co6UaMMWcWLoGTdzs
Message-ID: <CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com>
Subject: [PATCH] selftests/damon/damos_quota_goal: fix false passes
To: sj@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 3obiyw6uf8cwsish7zcg9oktcb6f9o3z
X-Rspam-User:
X-Rspamd-Queue-Id: 49EF1180009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797474263-925159
X-HE-Meta: U2FsdGVkX198ZcVzeAvp+dJwLP0lYgEIqkjJogqRAzq72U/epWLHsjbAf8jiq2yEf3iGCnhklHs3JWG+7UvA3dnoysOEFLDf0t6vXz7cUMAX9pExhSwhnM1+zbLW6O23w+Wf2h58YjBCtGFP8Qd7Gq1GqHI96iTjNu2Zy5ZCSr46f1twrPFUtiny9V2iLyPuGUEh+nJU0agu9dtOf2cP29U1U8eJagvlTPufIVeP8YNxKYllz7KEelIts+JW4aeDlHHoBG7IATF47GsSDvSvnYUBdrkRPL0AGtsY2nGAppW4HubzqSwoSWHo/rEYnxO07fUERCckwdXi4m8roHdiaW4eY5Df3uNv7GEk13Kegvjqu3ezourSrzdmvtoW4ESk945OvshnNGtfsHiPDBPJo4ian/2IbD89DeU4nA3q3iSCweCQK2nPQqoliuRpwBczkNVzOBmcv8/LN7X59uwoU7nb1mUPEh/f+PJ1ArVCKdCaBpBdidfkRQTMCIcixC0t4711lgf8EYcSrthZtgoaSj9sruGHeymxXJmk0oUDmqi1CcYHA3FIlcf9ICeobUZcGuoobi22uAANNb3zpjIIb59lG/Tq3QyYdyctTLyH6CvETWoPeeQ2PEx7zDbdVfiKrKnIp1ixU++1902DJzMEDAJX+uPKYALXUzBqvIyK2bUzXDtnORcNDW+h23Awo6jB3bBGXX4bGPlek9jNvFKoE4eyeUa6RyNGIEz/mzk1Gc0GGvfQ2aPn2MPYXoS1J1BYDiLiD9jIYV+wsupdBn8QfP86Z6efA6EfriQAQd4669PjjsuN4N0dLgeRQoMHZR2Tyi/xhIOr+bUk/26o0U+MBIQxQrIVT4RQTpRVxQXzaMtT1MDg39bVvh6R8xWk1OjKyZRq/cu4CfWHh1og/TjeJ7Z8C09KjYAP3PQ30+1I7JVkj4eeKmFG8/Uldpy2H+SMaK9jr3QZBwQ1tgeVmoq
 ao7+9KoB
 Zx2aIsNKRrcKCMQgcBPn3w4UPHIWgxGmHD3z7gOo3TNEYDcvkPObgOBapF34mMUtfx3QlmunIHorSOs5DdwrAtZ1G2uS2kGCiGARriowghfKwDv4d7xF2IfIa1NURAq5GWhTrOOZpANxK2Ce0PIFWkBkyTB9AjEwA1zUwDUJck+xVIWxiwVMspg6WZuGsqSXSsWFyBLU5ZnUn7QwDpMmiAce4ybr/q71TyRxQEwPBmbONqlHdKvBxUUiQc9GRfuSXlsGNcSYQqCxbJCknAh1HFZ2+31h5JntYfcPMf/4vZGUs4mkIaxf6Qrmo1BAAX6W75bTX4oZW+5kePNiM/9rDCZdeZXuF3DvgrDYlDrmX7fG+m3Ud0CubEJndviGA+olPn2cueDaeekIzkv/YZKsr7sMbuQhPciDJokMe8up2rtOBUt5ykA3yS0CSphkH/7Ze5qqdOznuZDS+Cn7+uI6EY/MsYNYjjLyntnyE2gA3J9pPnDJk5mR+XRLPqWxob2ilPft06ojI/6dmhgea6CnYuuRzpxFtjH6b+oRVRGV3D69YpgbNaZgfPgq7Q6+5Nsh2uaOoYZvx9pT5HieVCY+38U3BMtsSujks0w+tofAozV7y63CmBW54x8eLN6r7Ta6oPStWRBKRa90Tw90lVSE9Etw6nY8nDAc2lfZnnPo0z97JGOW9qCaOVT2nthk26xDRYmA8FOpFB7giLZk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: saiph.wang <cecwxf@gmail.com>

If access_memory exits early, the test can pass without checking
all quota goal scores.  Fail the test if access_memory exits with
an error or any scores remain untested.

Fixes: f1c07c0a1662 ("selftests/damon: add a test for DAMOS quota goal")
Signed-off-by: saiph.wang <cecwxf@gmail.com>
---
Testing (arm64 QEMU, TCG)

On damon/for-next 40075f344d27 with DAMON_VADDR and DAMON_SYSFS,
all 51 DAMON KUnit cases passed. The real workload passed before and
after the fix. Replacing access_memory with a script that immediately
exits with status 0 or 1 reproduced the false pass in both cases.
With the fix, the test returned 1 in both cases.

For the full DAMON configuration, mm-new 4e808629daee provided
folio_clear_lru_refs(), which paddr.c needs but the for-next snapshot
lacks. The same 12 of 15 selftests passed before and after the fix.
Two tests (sysfs.py and sysfs_no_op_commit_break.py) lacked drgn in
the guest. The working set estimation test exceeded its error limit.

On sj/linux damon/next 8b95c5243756 the checks need to go after
kdamonds.stop(). With that adjustment, the three workload cases
gave the same results using that branch's selftests on the for-next
kernel. The monitor was off after each run.

 tools/testing/selftests/damon/damos_quota_goal.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
b/tools/testing/selftests/damon/damos_quota_goal.py
index fed033a0afdf..2c5e4a825edb 100755
--- a/tools/testing/selftests/damon/damos_quota_goal.py
+++ b/tools/testing/selftests/damon/damos_quota_goal.py
@@ -79,5 +79,12 @@ def main():
             exit(1)
         last_effective_bytes = goal.effective_bytes

+    if proc.returncode != 0:
+        print('access_memory exited with status %d' % proc.returncode)
+        exit(1)
+    if score_values_to_test:
+        print('untested quota goal scores: %s' % score_values_to_test)
+        exit(1)
+
 if __name__ == '__main__':
     main()

base-commit: 40075f344d27515e6d6b9ed54e22d6b0de0d0b66
-- 
2.43.0

