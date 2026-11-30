Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96254606A336
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sb82mhiT
Received: by kanga.kvack.org (Postfix)
	id A2DBD6B05B0; Mon, 30 Nov 2026 11:47:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A05576B05B8; Mon, 30 Nov 2026 11:47:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91B8E6B05B9; Mon, 30 Nov 2026 11:47:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 692C06B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:47:57 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EA3061A0A74
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:47:56 +0000 (UTC)
X-FDA: 85492367352.18.DD638BE
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	by imf26.hostedemail.com (Postfix) with ESMTP id 112E7140003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:47:54 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Sb82mhiT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.53 as permitted sender) smtp.mailfrom=shalasheg@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057275;
	b=bhMubRB9bqcz4nxHQx1w5KBHb6URuqV5hGgF6hjemScSlzvKylpZRoBjYfDyKO5XGDaKD4
	uOXhoCNSnJigxzC1w5Y8Kx4mLhMzWv2/Z/HHfRkozPx2r+qLnu+W6n88dHSisMrPkx8Mz6
	BoB1rDlRHu96uLUy0RHx0rZczK8Sg0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=4OqtmamPktkQ6npWbkeGCBBvOiauJ1w71WJmjLckShc=;
	b=aK3D1w6lIVbXIzMWekElksE7VJVkubE+AujQdEOs4GzWQiCQ3/Xuvz5C3Syy0+3RDnFGAu
	wF4RAGciYQQBj+GcsPmfIRRP2hj7evFj1wmb1zvC2812NQWunm+x8duEONGD0HHJsHZ5AU
	xK+sYaorfLCHEVDsJ84Hk98dN0CcJKQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Sb82mhiT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.53 as permitted sender) smtp.mailfrom=shalasheg@gmail.com
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso7440154e87.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057273; x=1796662073; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4OqtmamPktkQ6npWbkeGCBBvOiauJ1w71WJmjLckShc=;
        b=Sb82mhiTnusYq6zIdfVS1PmGNIgMzwr2huV2Je+nNSevDAtWsd9Te2+l4aEpRhMZAw
         K88rZu8ocdLko+sZlOuPZ54qPVZGbbMlEHUKM9fMhQL5AkycgcY4uTyeJZ6pz5OQ3f+D
         TlzLcGeeXJl2h2I7tI8Fs2pgXJkKuSmAn0Obg+ZmnOp38RfZba//GhmC8iDeH7sSnGfm
         OXp1aX7xXm+eQCZcycfDyL7zizSxs1ZrgBYVEjH3u1JQhRVJjPbJGanRX4FnzQJk0xVK
         co19Ggzr19LoClMzW6ega1+0lInXLvTLHR+k3li3bkPwpJaAPOoOd0ndnGRrx6F3BgY6
         fx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057273; x=1796662073;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OqtmamPktkQ6npWbkeGCBBvOiauJ1w71WJmjLckShc=;
        b=RwNf5Cat7OFe/tckvwmdwlqaBI0ZJasKn5aL+zoXDuzHB4/zkEJ8PTi6hYxKRF66Pr
         j5vmeQlRBdY7p1oOOzN2n6F2XgTVpDRlHFuRUn3PUVmLGQmjHJrF1Gbyx/6VhRe5OkXg
         g+3a9CMDCHV54dgKzTvcoXX1jQyGMeyguiNUaRervzJ7/r2lPr2XLIQW+msU/QGBaFgD
         udsqUCnNLmq4uD8apoxRjD9nMQ8rVrGy3ivFJio/aphCfhd9KRZvhnmV8g/Xr+nmSOnG
         F6GXS43pLGCsp6UkIyKIkQCC3SCgwUN7jfqTEQT6kmcb3XrRD72DeTroWdrdoOJXc/9H
         uOcQ==
X-Gm-Message-State: APuU4Z/3KG6s3kUB/UqwxkkMo6f9dVN8wEL/863W3DnGOGQNSJ9H1Wjs
	JBSpjyx+OfHotsemn/9g7nTwb62GyC9Ju2ll6GZ/IefZZfbL8FVdLbGEnvh+oyy0xYF8KEXT
X-Gm-Gg: AZFdTZcvV2bwuDah+twGwD+w0Op8eco+RGUj0IcnSFnIiQcwZotplxqngmOa7l5l481
	FnkalMxvCBEDhIOqxyuukQnKn133Wcd0/jpdzpVw3pQlvMX2ttIS+CG8NRUjYHmpnJ9w8n+W/Yp
	upJsXkszmKZmodplX7tqgJiiuqkVbN+E0z6hapnpIKDdLS9dbnGLkUXFJ1jyWJQMSgmAquti+mQ
	bIBE1iOjoOZA8lf7MC67qCs1uqDHrQCoXaCJM04VzS1FWAgaENgXMstT/9fiDcFTGw8p1+7jifT
	K3MQtM8dbBQe9lnc9g3UqX2n1IoLDBl89kvC+J72hIJFclZQ3ZW9mnzcVM61WkrjHWUhdUFFd+w
	KQpsMBLZI0k+vDdH6bA5E4n6gf0RDAPvtrzS4Kyn1u07FFCcN6w3M8lxmMm32/kpCLLi4McNxn3
	x1J3fDTTpdjsUNt6rA4vpsHnMFYCvapjagUL4v72XGFfMV45XK96W+ht6IywzyHm4oN1mH+x0Nx
	EcX1byo04170v9pZHd3pIOmEN3yamy9zRZWSyytksQrQiAkJ2IiUWY6egrB3v6lRj3bJJaEWFV4
	tnMXKF9yZoyDi/DSOY5dJ3gcsIjpJsNqe4SEV6HUrPKXrueA3HbJitZFB80MOA==
X-Received: by 2002:a05:6512:3f23:b0:5c1:528e:1a9c with SMTP id 2adb3069b0e04-5c1bc8194f1mr10403863e87.52.1796057273349;
        Mon, 30 Nov 2026 08:47:53 -0800 (PST)
Received: from [192.168.0.103] ([46.8.6.187])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3475b6675sm2060338e87.62.2026.11.30.08.47.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:47:52 -0800 (PST)
Message-ID: <c94764bc-a8c9-4771-a649-ccebded0844e@gmail.com>
Date: Mon, 30 Nov 2026 19:47:51 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Egor Shalashnov <shalasheg@gmail.com>
Subject: [RFC] percpu_ref: deadlock when release calls exit on an atomic ref
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org, dennis@kernel.org, tj@kernel.org,
 cl@gentwo.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 112E7140003
X-Stat-Signature: hkc9ayu111ujkgmmqscz58gmyj3f6fgm
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796057274-451431
X-HE-Meta: U2FsdGVkX1+AHfj81IFYcCsk5UWKdK8p7BjQR5rxZMeztBkWgcFf+XYU0DCnXYoBAUwwyRMZP/vNb0S4hqFyRTrbUuleLn3dgMCDCzxW8YWUJXhqitIxQkzVSbArtkhBJIWwHqFnZ+CZnPDvMozC8cBu48+2qFw8K4ey+fdqClSIsuu501gpSrCoc3N70DqjnlpqM4LEripoRIkFlWWp41utllmJ1VFxqOgwVy40KZpqoo1kBooMfQU5ZS9Ah3ADgbq5RGewTcEdMPbQj3h749Y5s2lQHVPjlc1tS9bA3g4hEKUBfzNAJk1nB2i133zt/HWhEnoqkzcqdGymXm8bSaWqNoyQt9AACV4X9n4Z6dllXoH7ACn6J4eabPiQryMh+iR8YRDsOCOrQ6fUb6R68eqHQyH3lWNHfDwugJxsV35WkFQOyqoMDPokCUkul4cx0v7l21NyksGOU2C1ain8hILaZxmxjjv4ZJYP2g8vW+YfeXG3s0tQgNDFTiaqqG4jK3XxTxxAnNEazXT2hZhvrcMsee+xOMQgxyBLV5Cv6BTOVHhrcdveyeUT8cCdVRzJgAgYvqaj6lqqVRXOW35rRtFD4JV+Pz83eqB5CfjRE+FasT6i6WM6wBKT4rwGJqmkgBx/1GMSk9NqENjsqFdPj7EzNhTuL18tUpkNqKxZSuoIrvXrQ/Vy37VzkQNuzB5H2sh9ide5A8XciG15MV7sZZMll4bRngr7gM7NrUReEf6rMsvRR8CyCZJv+h+lNG5AHu4MT+ARSP1vZPLGN/X4erTCHmFgfi1Ligk/NbOdtik4Bv2c7DkpEaVpvc8Hr+QR2BviandqYiUG8bUgBjaADuLjbzooligsVCBfPaIjRVyRYWzHVPHISmi8I/pT9dmAJp1daWCdIFyTWvSGQrSPKnhWo8BdrWsEUK9EKi5knPVS2Xe1u0cpSeZq3J0RSR6at72arhXdywol00TkjaR
 Fs8Jjosg
 YAoGhzSIDLbO17WBI2chUny0qmBqjyS3hXcVUlbetThjLl6MPEPV67gWeJFonC6wd6jyPc76CvGBkB+tAg6z+cFXZI8M4ZMF3rHoxLO614zNidtLqD8FiNj2cF+BldkvUPnwukhvAd3HqSYKfwA6Co0O2D/CvHV5fTmYks3sy0GHKb3hyPQg/slUVIPVbdFsbU4j3RR3o9KKZSAtxLvp3fNNWXBn05mDTwJJA45KENdz0OHJVx7kB5cs7o0S7RJ9VQI2ccxGPuzGwh+E+Oh5KXOEqkk1HV4J00cV5xDdbjD5VY5LuoEcoSZJuPJ4dg/OpzXBjIK1TLO6szjVH4xFUDucsFhvfyFlkwM72FSl2Vkmm3eV/oyp00SlWLf3YqLdJX+hiFYuVJ3DYKJ6KJdN6tUEDBuXgNu4q6SBof/ySGYoiG34gH/zS48gmCeeKknF78VztqtTJ7C02coxpdbS24ZhwuVUvkedEajHN1TAl0x/BelV9Ku5nBi9pqPw3jFctcJVouO1quriUekvZ/KY7a8X0HeJFinoaMm/BDKeGnCx1EkyITnM69A45xBErbopNDhPQ4CGbC+YbKtEChCt67gz0EbHZfMVmZBaAFPUfdkweLgsUM+3w41I/rPUIDugG7jGCVIA3tmzkDOuU7VFLRCmpA3de87jETSFyResPb+kHndz8V6JVvRrjS2j4mPxXGmDXmnW1Ej9rAf8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

After implementing hashed switch locks, I continued experimenting
with percpu_ref and came across a deadlock when killing a ref that
is already in atomic mode and whose release callback calls
percpu_ref_exit(). This also reproduces with the original global
switch lock.

A minimal example is:

static void release(struct percpu_ref *ref)
{
	percpu_ref_exit(ref);
}

static int reproduce(void)
{
	struct percpu_ref ref;
	int ret;

	ret = percpu_ref_init(&ref, release, PERCPU_REF_INIT_ATOMIC,
			      GFP_KERNEL);
	if (ret)
		return ret;

	percpu_ref_kill(&ref);
	return 0;
}

percpu_ref_kill_and_confirm() holds percpu_ref_switch_lock while
dropping the initial reference. With no additional references,
percpu_ref_put() decrements the count from 1 to 0 and invokes
release() synchronously. percpu_ref_exit() then tries to acquire
the same lock:

percpu_ref_kill()
  percpu_ref_kill_and_confirm()
    spin_lock_irqsave()
    percpu_ref_put()
      release()
        percpu_ref_exit()
          spin_lock_irqsave()  /* recursive acquisition */

The same situation can arise after explicitly switching a ref
to atomic mode. I have not identified an in-tree caller that
triggers this exact sequence, but the documentation 
for percpu_ref_exit() explicitly says:

  "The usual places to invoke this function from are the
   @ref->release() callback or in init failure path [...]"

When kill starts from percpu mode, the transition to atomic mode
takes an extra reference, which is dropped from the RCU callback.
This prevents the put in percpu_ref_kill_and_confirm() from
invoking release() while holding the switch lock. No such extra
reference is taken when the ref is already in atomic mode.

My codex agent suggested the following fix:
diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -393,9 +393,10 @@

 	ref->percpu_count_ptr |= __PERCPU_REF_DEAD;
 	__percpu_ref_switch_mode(ref, confirm_kill);
+
+	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+
 	percpu_ref_put(ref);
-
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_kill_and_confirm);

However, I'm not sure whether moving the put outside the lock
could introduce races with concurrent mode switching or
reinitialization. Is there a reason the initial reference needs
to be dropped while holding the switch lock?

If this usage is intentionally unsupported, should the
documentation explicitly warn that calling percpu_ref_exit()
from the release callback can deadlock when kill drops the last
reference on a ref already in atomic mode?

Thanks,
Egor

