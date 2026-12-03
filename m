Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2549606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 04:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o/oIHYIr
Received: by kanga.kvack.org (Postfix)
	id E80566B05B2; Wed,  2 Dec 2026 23:42:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E30F46B05B3; Wed,  2 Dec 2026 23:42:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF89A6B05B4; Wed,  2 Dec 2026 23:42:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 549196B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:42:54 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AD3D1160570
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:42:53 +0000 (UTC)
X-FDA: 85501426626.17.789E96E
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by imf23.hostedemail.com (Postfix) with ESMTP id E4EBD14000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:42:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="o/oIHYIr";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3SvMQawwKCNM16G7HL7H3BzC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--chriswiseman.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3SvMQawwKCNM16G7HL7H3BzC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--chriswiseman.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796272972;
	b=K/3KEtEV6HF5u9WSZVYYOdmgiilswTAJwTDo3sk+TbZZVMm1TB8KaeN7CTZrzY5YdKlFGm
	+q/mExj+YvJtzEsxd+j0MkcPY21KIJ4+U0UE/EcZCRWHLiviYKITlu8+FY6TD/mqaalbBN
	T1keiEn8Flaap/34FHGLQ7++0XNBSp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796272972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=29pVTGFZ+iOfajAyVjga8CdGZdLn7PIIlGHX0taBX1w=;
	b=r0ks5Ygi8LN0TrMG1g2W+uVl9VxpI/J6R2FBhehMQGLOuXeck2xTM4K9VMA+uTiEY0qwyl
	+dn+W6zscsYegjYdm5ZjO4u3ikGjfwzPn4dyykO48yyNqoz9ZgCnzGBsOxxNmXAXoUcdpq
	1o9swqVAttLu9Ztiil06ZSoXBIH0aqQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="o/oIHYIr";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3SvMQawwKCNM16G7HL7H3BzC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--chriswiseman.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3SvMQawwKCNM16G7HL7H3BzC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--chriswiseman.bounces.google.com
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-154e9d2d94fso6067475c88.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 20:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796272971; x=1796877771; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29pVTGFZ+iOfajAyVjga8CdGZdLn7PIIlGHX0taBX1w=;
        b=o/oIHYIrm69he/mR9cmqpkVvsLeqMlkAMNMGOezy1IxNCWCPU8W1Y0UseVju7JcpqR
         T8Lnh6ojneTmi9QwKOPGuNk/lz9opuVvOkp3YH4TkL/qG4u7OgAqF8PvCWlxb+OkkOXd
         pU0bvB7OnWfPh0SjCxDpmuP66ISao3YbhNNlCcDCE7sC7l3GuJBHbzPmMkI85Zr8V/Nq
         Hzjm777qoj2SeZJcVDRkNZRpLG9WXnovRcjwvrXRE3ikd+K77OnIvSJb4Byu1VrOLtYO
         1IbDEnrSgz1QrBIa3GKXZ4s6O8JMVSXC8AfjjoE3/WvflbBTDOu0ih17+OMGoW/Sbz91
         Yv0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272971; x=1796877771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29pVTGFZ+iOfajAyVjga8CdGZdLn7PIIlGHX0taBX1w=;
        b=Gx9Tk1JMfrF2ufyxN1sfjjWTyccZOiKaLQ4Mfl7R4CrA9APuMud0KeZMFeZh8nvrB1
         ZaP/4YShnG1F+xjjX0aIltHFfxgWriFlh33tUL3XY8yrkQplMj64MjJL+W4+aHXJobYn
         9CSDvlzvswFaedIAXPEhU88q4ENl5c4R2pLHS9bGyNVSSjGa8t8tFAvc8K0WzKg6nakI
         0oih2BiNw5HUDxOVnTROn6Cs5Sy8G/Su5ZiAa6S6nG3yk93tX7XCuS9e+yfT7brbNwV3
         B3l7Q+Na2Zxmb7515YoNOq2eCRGQho9OsclbbNGd6F0xkuuRX0B7iqYnjawDeH2lOlyJ
         3ltw==
X-Forwarded-Encrypted: i=1; AL+hErFt8qUy6gYwHfx7D2d2AIq5af5YDj1HLl2VhbojYP5zwBDVkQk+obqzWluhayTYIMHdq0WS0BKeIA==@kvack.org
X-Gm-Message-State: APuU4Z+doDm4KTL5ZHo0SPR2KQrK1D9s1sVzKees2nXTpfRrWP4kDXlX
	Onjii9eNbIRhnCyS6kZK/P1F3eyF8XOncHEpc1cEAF75Xps2K6OjBRRRHk0vx9jS3pnG9sNWCWc
	atG0ddYzEP1OpiXrdFXkNX8LaLwLy1w==
X-Received: from dlbpv6.prod.google.com ([2002:a05:7023:906:b0:195:d59a:94bc])
 (user=chriswiseman job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:38b:b0:1b5:2dce:1b6d with SMTP id a92af1059eb24-1b55689ab30mr52362351c88.17.1796272970245;
 Wed, 02 Dec 2026 20:42:50 -0800 (PST)
Date: Thu, 03 Dec 2026 04:42:49 +0000
In-Reply-To: <axDknU_Jp0asc1nS@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com> <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com> <axDknU_Jp0asc1nS@google.com>
Message-ID: <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
From: Chris Wiseman <chriswiseman@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Barry Song <baohua@kernel.org>, 
	Nanzhe Zhao <nzzhao@126.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Chris Wiseman <chriswiseman@google.com>
Content-Type: text/plain; charset="US-ASCII"
X-Stat-Signature: ct6snoit3ohxeb7qyhenfeu3fnm1inp4
X-Rspamd-Queue-Id: E4EBD14000B
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796272971-840134
X-HE-Meta: U2FsdGVkX1/J1VZnoXKCnaIv+5KOvB8RqeIUldqDgXaX+hRzdO5bxbrxCgYFwbZPyjpfTHZStHQ55MNHQagOGT9cEmemWIoBAdniEX36qdz4Zq/h0HvjXZN3/ePBUOK896Dbi6Qok+UGpWLefm7zHPRt9l8cthO8g0CHM6JJlKztrJrsr7mjELbJ+bt1fw+Y0b3xg5WLCmzbk39w7HyV3lObgiSvZR2CANZDs2N0YRar9sVanouEoZNHozvp+MkMvtaWLgA0bhoBGHtBN72ZYr+q2ACYfmMZW+k8h4bxaMpg6v0YdlEyhcmmjZX3ynRGtpoUiMZouDgyT9kd/BaYR/HhshOrO2Clntk2anyWMB8TMinC1j2nOH/xONIBnfUJ5dPJE1H7QkJ0nxTyyBsm3BSMUb4w4JaEnKqEOOx/gkhqYDP+KLmgWwP5ngZLezq9vS4pm4zPLPf2DrYzOcaJ6WmLOrxf8ARJA4BKRK0qHWrRd44SMuKyJm82ahP6RMjt5UKXLGHlU2iAZW8OOMAfUbC/PyA0Ovp3MGHjNARZJXTSCeC12iitmn9XcC3HanY3wmwfZljh4tovhOoZHfZBPKTjI2KzyrJEE06HnMzc4L/o5KpGRH1mSCjB8hfBmnjfonVyXTRRcVVYnAdU2BljngB5sHaRUWoIrg5j23/iZO5OzF0KjFkMZnbl5RXvl3r9aPHBwa0PRjgrV9GdFRQiPSd9P+iZhRMrc27XgKSj7DbXJBIopVx72LQvZunFMySXQy4Mk8m/qvwiq4oRIjFqp8Y4WD6SX2pNVvOqHldM5rW0tYKZnPByIdgLEYn3hmB2SZeBB5rEfLmqz+uOpQLWE8OivQbG5otAAXBrZVK1TwEzRWfPsG3+l0Y+1TekfKy8XCQYPkUB8xSrfSyFB5ESrjdXBlbN0LQgr59Qz9W6ITK+BVxxrgcVZrbVg9E9DAm8SXLkH+f4ywmIZ5JYhNp
 161W3nwo
 bR4rtK8uiHAcjuYGifvhQ5mZpgCXBa66mClTKwa1aY/BlgK8I9AhPK81fVThkkmUV1oW+c6ZFoXm+eDd7AP39Xwp+GCjuxYa1HLQexIqcfXeReb8Bs6rR0ATlBgINd7NwIRaq0s3ISufK+6gZ0mTh9CukJEXUdvfVUzAG0B/FBKJH19EUQuocR7welcD3t+MlVE9o+PXarHv9WhA9UkLIGLsAvXljx0Ca7M+c7rJ/D/wJqxdZpLiMfMdl+Zt8qHvLP/uDR5NR4n0kybnJWHh9ptwxKVUqOgiA0n3I28fbciKmKiZmHaxWZY8vzVtZpV73UKweqxivFwcoSL/MzJTW8VpGZiWg4VjoRDD+tcSI/0ggE3mOVmpjKSbo5E+x1KytL5WwbF1NTeFPlecZ/prjDa5S/2oSMD2Q/50ggqDGLyhr43pHEBrzsmQPlRG7+3DeukEBcLJ2rEis8F4Bs3OR27CCLYHhLK6HWOfhKV9Nz6Wv5BbBXDae87QlMOrj/3CCvTSTU+oscYX4Y+qaZFn7RNneLZCv3iZLEmJjll5runM03zrosA+ZBK6ztz6/Ba6JyDvaIws783fl4MSyfJMnkduC+mJMjw8pSE7XHkoSDyRKOjkHUpdekE0VZyYFr4qQsAXy3uQHwb7nb8StJUj7rrh3HRuFoX1ferJOzV4aZDYQ7/TL16NPt9OTlNYaVhW/yhTqJKP9tyXoSMwvzZRmnM7g7okfu2t/AIFdwDebHi7ivviWcImDCVFkHqouxcBq+o8cn6zwVz/S3QaNTFhKeX1aIqXq5X/ZdA4l7WI3UrRLWOYUMlt9Hs2vVQo3fbljbMDmq5D3TtICUashNp0kCTJSZGzWUK3APPeDxzFcCD9RMyl6bIN0ibkXGIY63n3mXpnALFv7P1VKLXGPGx7cb54yjUvDqMoufLfMTbXpEoO76wlpLN5c+slpOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey, Barry, Nanzhe, Andrew,

Barry, Nanzhe, thanks for the Pixel 6 numbers.  32 MB to 182 MB median
(622 MB peak) is a real regression, so the shrinker removal shouldn't go
in alone.

Sergey, moving compaction to a background worker gated on
zs_pool_can_compact() looks good to me.  Three quick things on the
sketch:

1. Can we make compact_threshold writable after init (like mem_limit)
instead of returning -EBUSY?  Android needs to tune it live without
resetting zram.  That'll just need WRITE_ONCE() in the store and
READ_ONCE() in zram_schedule_compaction(), since slot_free() doesn't
hold dev_lock.

2. If it defaults to 0, removing the shrinker regresses anyone who
doesn't know the knob exists.  We should pick a non-zero default from
data rather than guessing.  Barry, Nanzhe, could you test 5 and 10 on
that same Pixel 6 loop?

3. The 10-second timer doesn't know about memory pressure, whereas the
shrinker ran when reclaim wanted pages.  Not a blocker, just the first
thing I'd watch if the Pixel numbers don't come back down.

Andrew, please drop mm-zsmalloc-remove-shrinker.patch from mm-new for
now.  Once we have the Pixel 6 numbers, we can send a 2-patch series
with Sergey's patch first and the shrinker removal second so git bisect
doesn't hit a regressing commit.  Sergey, happy to carry your patch or
rebase mine on top of yours, whichever you prefer.

Thanks,
Chris

