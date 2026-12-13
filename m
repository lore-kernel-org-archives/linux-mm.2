Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35D75606A325
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TocwMnMc
Received: by kanga.kvack.org (Postfix)
	id 3E0E16B05B3; Sat, 12 Dec 2026 19:57:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B8446B05B4; Sat, 12 Dec 2026 19:57:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CDB86B05B5; Sat, 12 Dec 2026 19:57:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F23516B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:57:43 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D8DB6A8ACD
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:57:42 +0000 (UTC)
X-FDA: 85537147164.16.7A37548
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf19.hostedemail.com (Postfix) with ESMTP id E83851A000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:57:40 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TocwMnMc;
	spf=pass (imf19.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797123461;
	b=4eaDAZOpst4ABDw/uVmoR8MziUfQJ9pkQRhGHrzAKOzyu/rZzPhH2LW0haXsiBMZC+fk+J
	vlU4ePs+WRKjSTisqSNR1rdBS7+yvRrL0Tkdvl8o2Ao5j1eGmFJ7lqi6Df89Qamw3LEKS1
	wlPw0fk1DzpCUDEDBMad6X8P262lG/0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797123461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
	b=i5bU2iaXozQzzu9p6WR4pPGyTOK62mqrB9oPIrjkmg0yqt5QriGYV57CQv3ghgxD27VScV
	k/W7a94neciGCSbH3WYWGfEfUp7uKe7Snjx8kXbOhkC+g1Du8em7kOkQfW09gEC7c9GO/x
	1Fi253+BoEB+JNbjCEXY2A8/1CY7xtw=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TocwMnMc;
	spf=pass (imf19.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2efb7c0225bso5770355ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797123460; cv=none;
        d=google.com; s=arc-20260327;
        b=l0ogftVPknPWv+pPPRueah/unhkEzXHa1cZyrC+CY9GoQ9z8C0FG9ayGimX3iSi6ck
         CQIzIw2RqndBGqR59zHy2Dqr6XJ0LGgsL62+WHri8mKTXJjEoYK28OszejoXtPv/6Ksa
         oJ+RVvgWQw6N+67EErMLChIisBZy7EEvM4MYGdyTnLjNoPkj1+PuuLJTZrKSl5q0Gpec
         ZOkte+qhekDNJWTih3vDKBAU1UHwIC0mu03H9U37XH9xByj1LsqRx7PI4xrpwa991y0J
         53piqsdftBKPsKmaTldWZFl+IZTuV+rLr6Yf1cNjdaErPp376gUl/ol9v7sJA2EnrbOK
         937Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
        fh=Os/hrju/T0wk7yNPnb5Hi/5sD0xpvOYdE74woL7gDi8=;
        b=C+c9QTKTBzunLcHNqL9c0/N0y1KXUDivh8M+QKj8kLeGXEMV6pcRzRWSE1ftGDnPIV
         ocyUY7ySjR8z85qWblurC2CxGIPpNJLxPGXyycAlNRFg1k+9Y8MfCL66TnWWdqZ3fe7J
         LqIg3O7e3OhGaeVsHVQld8jm2RjqsbGfphKsUAXXUpYIn02bbGbG6ChDsJGFiDzQA3pb
         vtOu0BNgoOheT1UrGW7gNd0fP+jteK4d190hEyRH3HscxFGtTOa70gizh5YF1OS2Z4yu
         7FMD/NQwmtpmVnmUfiB/IbEP5T48+ZUyVXmF9X/uXWiLSBsLbq92grtcvNY8k2GpM1x6
         2WwQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123460; x=1797728260; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
        b=TocwMnMcH3ZlTDzC5vqOJCvNoxMdg4OwgssDbSSsI/S4YZZ0jwf3oB9oGJDWvX7uwF
         aXhRowL3fUKItnpHbwKWzJWG5ZAk8d2OoHOfbewOf4v/TZag813Hu9ci5sFkhJO/5SEu
         RwX/IJ+CGY9FPbhPa/GP7Dq8WFybwakaaTZYAiLuvAIHSfRM0Njv2z1NbCbBurQN947X
         V++jEoIl6zUExp0d7uu6WzujAGqyV1hSuKluv//FJCXKxX0DDPfaNg8jaC9uZ6r0e1uo
         RQHU8tWVBJ5veXQi4AtfuW8jyKnBfnzyiM9tlZRLXH9cjlZxI8bSOa3hZ+k1aRGay/7u
         p9vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123460; x=1797728260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
        b=upGqyXTMEdJ4N7YGnJPe0HZUltvoQvbQ1bmqxYDOganlgD14iIQfrpnki4Ggyk+Gu0
         cuz2XSeEuQXG71//KvUkvPczquqQ22j2RRmCcEQGLtRnSOuNzSTfKamUIGCb2TemTqSc
         wxMXgEi/OXQQqupoKt/FxeWd9Dp+E+UIe+eVf6AdWR/pYEHgjl03gXYDXfb7ExqsKSJz
         evNfQrXYdbzCgh+su6oeXS03pRd+biNG2Cx3ghAgvrBFRIJSiKANW/GLPICbrtqcJ1TH
         eRBLCgkQxTBDo6HnXuJCZXRWhCIYQR1oFVs+b3yQqJnXGzEiD0SGMKjUXimR9KTDmGfs
         6dpw==
X-Forwarded-Encrypted: i=1; AL+hErFS+YpxSGZw88IVEoIokIluItMo9hV0d5Al5oKmjG3rYsl/LXv33igHZajJ5gK1JmOmzRYXcpgqsQ==@kvack.org
X-Gm-Message-State: AB4q+uHzESVamZTw3o573zJ+IPbr+mLCjRsJ3/+am4uz1cODsed8AtRy
	4JbRI2iRDdu7yWALlU5OHlO4kT0A92DI6shlPKYJvpxopL9EqBhijMbJ+RUTHRfg+bNywNKS3St
	5KpcuP+SOu0ch3arFZ6aUkJTPIB6+jKI=
X-Gm-Gg: AZFdTZe5by3fEK+lLSYdSWgxq7jvMnI4tv5l1z+5SfHWcNNhiR1lactEQYNKU8485mP
	EZgFyoQGGNRcgRNGd9PlGlBsO/nVtuj/Xnn2VnZrG5Uz4Zgp8lJyNsKB7CV77B69mMDl9irr8cG
	9MEqDyE/V5G+0TaZaumIX8vhUc4AMBW47yGlkzdZlblfrWG4Oq9P7YkQS0A5QCEoO0L1gZdusQO
	XX2KMQweJ7TWIzz/xVsyi/3YrTLKPiGtJM5iXGdEY3JVwYHNdiw4qtscNrtXTtChBI1AcK8Nz8g
	UC+rMmsZuiT7pMW4u9oPyvvuGtXc+8SnOJAPL7e8zVq4E51sZkKjs4YI8VzuGGr4GO/WhrvYRM7
	70ivKZGm5sdmXB4lYligUBlmZoYEvvvp4OALH9AMVrkEUfUFh2u2asvuq+Fm0B8jiNhWB/jk=
X-Received: by 2002:a17:903:1a85:b0:2f1:6721:18a2 with SMTP id
 d9443c01a7336-2f49aca4088mr22057405ad.22.1797123459653; Sat, 12 Dec 2026
 16:57:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
 <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
In-Reply-To: <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
From: Pavee <pavee.zheng@gmail.com>
Date: Sun, 13 Dec 2026 08:57:27 +0800
X-Gm-Features: Aa3M54rFWpVzWKVvQbjIBo4Am2oUnQfloSOgE36M8aVfEiDgzjWcKpaj9vGZiPs
Message-ID: <CA+razEOOZQ32c=715zAobozT2zK-wm-bP-p_hVssX-7DDb4KCQ@mail.gmail.com>
Subject: Re: [PATCH] mm/slab: always queue irq_work in defer_free() and defer_kfree_rcu()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E83851A000B
X-Rspam-User:
X-Stat-Signature: nx4ygf95q8bcy6zwnbwbd4ezpheiw651
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797123460-37290
X-HE-Meta: U2FsdGVkX1/2PczfUe2UyY2iBnR8t3k46HBMGeejHBdmt0kAlF3RnleHQ0wK5Qzs9a1+bfyR+cr8+G+PIKfqXDNdQWmBQbBTUE+uUTyL2oOFZtuLoQ5IfR4Hs8LWBgklQ1f25V9ejk39LWAN7z/QlB42DG7tgkprzz50OyDiTctmwIZciKkQezMz3H1HSJ9RzZTj3lAV6w32h2kpllbE/BZGpXqPjch9mK8wtvydeJMvtLyHGNylZQv6jj06tEm+V6XFg3hh7oZPHvWJreo7dLRZVJtBf30Qyh5V0tTY7A7BrHxetwTLihl0ihul4c0nWm2QXHc3VGZcZWdNiiXP/ZBSB5sQhmYIPpNVgXD/JTFFikpNOCzcNQ0kwolbZvcxwi0D4dszKGo4ln6xbIGWUWmJ9oWjmKSlYBKQ6i1chP74KoEpAfO1NHnGSai13lMXlHVQrY1jGZ6U3W2Xd5yuHoNaeHbKXGVc++GNvgSzj8xZUbQGJwHJas17K8PjmP6rBMP4jqcNa3TFXXC1UoC3vdRyohBzlnLiUzN+AiTAAp4YcJlnNKr+hDCGoPWYsXtDMYk9SEVylH2uNNhrJTSEh1nrH5CEtrQM41Ubigkd/Xn6gAOk4XRC0fzdc24oQdaZl7Cvf/DY/wqjWx9wI08aGx4YqUou7uE36lOgCKxxdNba37bksM/0LWy62uZlm/jBvwylCAtceeOyGSVU8GltET9IIHrZfKMaYGs7F++d5myUHinQhfefyF9fbvFwnyT+JaNIq+lai+CUUsiPpNURt0rQRxU1P6HNzQGeuWf9rBM4TXORwEJxZnxC06HYmUs+ROh15N2GptXa29euxnNRECkbDG4jpnKnrCBY1GV1v8XV+yvRGOsOrJPFjHZ1KKKVGs+AfVeEAO8H5MFEp9mouSl2+P0XOF/3geXA05SKAo36kIVjzrF8dJRZME9xV421/FOciQqE6rJrqii4dsP
 dRenqHFT
 19ZyEkzrm8euys4tbuOtjQYSLiGk+cnEOgeh2pTpcK2/0qCBh+iExm5uf2BSzh0ZJK+7drqULvQxEAbiMQLkcNr7IxW/VDRYKy3IK1Y+qMMz3Ho0sJ2fiHFs6fOKzsIgum9smqWBzJUx2brO26EymYJkRcf2ZD3VHe5gycsXRDjpjHWp7akMuSK5xTtuq7GQp4fYtUSMIg9nPuQtPY4/qzAKtgW5WpknazmoJpdg0Oug2trC8trgdGZBMo3sSlq7gBcW06NgkXFh3sTtr++5xLKxQxIZu14jgKGbDVN/UkIO80G75hRHpU+jk68+vobHvzps4sNnj/CTr3K+qyyFfUxQHUdSV+y8S5PT/IjvQ0wIo9UBMAjUQ9lk0Vyye4MsHbCAKWf07nE9e+wRFlN/h1NygsapKsRvS//oIUwe4yaHQ6HUtXzd/5E+CgfzaK5rg02eIGHzVHYyF71aZAPhbFr+7vsuXYe0LJC5BBMmhIwzRD+nbrVvC9I0vf74KqVmsyEzrCoCHR9crnwKXN6cL5ahCWKCXUAkP2q5uctmnEea4mJSDpyOOt5XQmXUIOOkmJ7GQFS2giYnPH0RJqvM2CNd66en8jB4p0mD7iTzyhgnqBHxdvXj7p35Fmrjjz3cFxUM3Ns3Wj4aKaIvTCjKr2v3SKQqxqXpuKtO5lE45vS3U085TRpI5ASbRl2FjIJKFsjp6heH++/aYKlV6ZdGmZgoaGZItpmmCh3MmISmnWZb3mJIc4cQTbLFyvLg7FMsLMDFQPx02IB7c6ew=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Understood, thank you for the review. Double-checking the tree confirms
that defer_free() only handles immortal kmalloc caches and
e_rcu_nolock() currently has no non-test callers, so this is not
reachable in-tree.

I will drop this patch.

Best regards,
Pavee

