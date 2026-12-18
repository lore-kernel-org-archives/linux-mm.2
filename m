Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7820D606A323
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbeJUBTh
Received: by kanga.kvack.org (Postfix)
	id 49FF26B0756; Thu, 17 Dec 2026 19:59:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 478196B0757; Thu, 17 Dec 2026 19:59:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38DE96B0758; Thu, 17 Dec 2026 19:59:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 19EB96B0756
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:59:55 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A52B0A80E8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:59:54 +0000 (UTC)
X-FDA: 85555296708.22.07014A4
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	by imf25.hostedemail.com (Postfix) with ESMTP id D1458A0005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:59:52 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hbeJUBTh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797555592;
	b=1J00KhgWC6d4uQNnDfcOxMiENl2VONguKmC4IgWzgNGiuBVVmJhWhONvVhINu4JexXQGky
	w1Fcim3s0qvvVM4EE8X/abCMBF9/MhCoabS0ZXcfb2PVNFiVEzZrPW1c0Cs0ABgwG/SRbf
	arfX/cUnFk/hu0K7agfhAZtZ1E+pLQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797555592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
	b=25JV5hKgDBFT/c/pI8xaNtVbcMD1tjZI6Op5siYM1OxS+01vObtg2DTvvnpX1vX8Zdj7QD
	MTcdz9RR+77Fq2g0keKaDIct7nCCycLrPT7OiIhHRnVisrJckkOYdhBvt6fyqkF4SwOGbF
	i0dk07S6NnwSl0qKP/64rPZiB0lql7w=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hbeJUBTh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so808824c88.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555591; x=1798160391; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
        b=hbeJUBThrRelF9q8yWHrDtMC3y867mEHY+cZlMR8xkU/LX6a0X0Yx4+aFiepbK1l7y
         qXnb0vdVKINQwyR2s2CQRPt2L5dAvf5a2XHTLRZ7gG5OOlnOejyx2wnrBAyMvfvikHqD
         jBVN8ofkKDcV9k4F9VrNxS615ePOQ3o5SsXg1GUZna44AuHQ1MmYTYJZeK+wPQ15r4A4
         RB6dBp/af0QEuWFL6ug6TosEiqSP/l2pgB49h9t+PSmE8UUG1RhqR243eIE7hXlts10W
         s0bEAMeslwINmIKRBQChbCzFohey3ZXyb6XkYk/swklJTXSTNLxmEI4yAiNGCmuAaBRo
         pyGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555591; x=1798160391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
        b=hDlgslJKQcXQ8jhRo/DbtocWqa6fP41oWmDIBC+Hv4KBOwh5DkiKlFjE8IjrWlK3Fj
         FGopTsAvMgP7mYqrP6D/wxODjoXHP+PvC584Clp5eJZT7d8wZzKqRPlcNy8+XXkmNy+g
         oFsHCr6uX/EH6uoWc3g2rfLzFei3IYBPqAcT9tf9SuOAg6LicuxqAk1rtrINJ/ObYpAD
         MVBtIeKq+Ir3aoYmbWQXhUj6hQaiw6XP0BYo/YJvATLcR3cSS3LovteA3XjKzJfzZH39
         Z9VidjkwHfmjf8eS7WBfRVKdB/noNxagO+oJ2uwsrgix/q2kABszaJwSNFm98yC9zVf5
         ypBA==
X-Forwarded-Encrypted: i=1; AL+hErEmiYaIqkyIXFcVsxQ3iC8EdWF+vkknwqYsrQEEanKU7zCTb9i2mNI0oYZ7d3UtDa5zbqx8neFr+A==@kvack.org
X-Gm-Message-State: AB4q+uH9N8Vf6OBzIwzCi6DKmlVvEwwzOxSIHrDkNQ9TMnfMRRHEarKS
	+NscAC66tfSwmpLGZE9uLtndO465xqj0QvI93qJ2bHZryEZP0eM9fJOz
X-Gm-Gg: AZFdTZcTUXRZ3MmW3qZORCPbAikfVHc+XD8ah3yDYGDy6nEw0X8pENmsAj9QeMbv5Hx
	6HeuqvQE/eExdwz1/v4PMs59l81U0x+WnM7DhpA+fPl+ppsr7dhfjzQ4NfJZzBhi65Su4ySwCXB
	eOuw09XmvL2VdwfGakKMQUOA5PGe4+zIUCbbjJ3mHuAytfWhND6ruX02ZWvcAy2+gJbE87HEGbz
	Fl4YY5Ha6hRlk7fwx5PO39y+sr3r+Wcf7tGo+qLx7Pflm1ZB7o9s7zLX70nfY+Z8wtbTlhIkLAo
	NYTM3fAE6rDfoCz6YyuBXfsR/E8bkRgJlPc9W+kAzF7lu6dwQ2iz/lFiQLQdP3Lf/EK8bS5o0RU
	ozpfQXyy+UGK8VnN7iR2dWR1aJVzed8Anm5Qmu20+61u5vhPP2fJ5+MiYmH11kFmmPCQ2RbzNej
	I/iEBtzlHCJhfJgCeWyM2oZkmX5WhMj5IhHPpVDmt+ES0rf6AMNyHF8u5GirWK3sep5Big4wa3W
	fskmFAgwely8ljEMI1SaBnTQWTbxjPJ9q+PrH28GEmhe1QGbfQLxS3Q42wmCcAQuPKjvCpbnWuu
	al62JMsk3UOvM/dOmVMySAQMz1VfFev/mo2fI9b7aNPZTMJZ3Gk3uXeLnf4z/RGYs8OaiAQW+hb
	3cQvm1nL7DzckFf49v0hU6NUacb9+sRLB
X-Received: by 2002:a05:7022:ead3:b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1be98e6665cmr447392c88.24.1797555591396;
        Thu, 17 Dec 2026 16:59:51 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm2382396c88.2.2026.12.17.16.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:59:50 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 16:59:49 -0800
Message-ID: <20261218005949.2553917-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org> <20261217181132.2249852-1-heyheyco@gmail.com> <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org> <20261218002134.2529324-1-heyheyco@gmail.com> <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 86cqi8pa8p3nmonqz9sc8fum3ninud1n
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D1458A0005
X-HE-Tag: 1797555592-297031
X-HE-Meta: U2FsdGVkX18gkGB3puvdidPIuGp9ynDnDiQdalBW2qSuKhddoqU/Riln2Iw+U1LHDvOGd3JlFcXhgQd6dATyD6xKAcoMTIBCY3Ar93GQdUdbyPPy8z+gpt5ps8Vbx0aULJ1PYLVcBfLN4s23JswQJG20MUpZCa7feOg6OtP6WwTGuWX07KucmQPfQMxpx+c3Dhy4XcHrQN5uF6b/cOy+v0FZKtP8KSb9r2eQDPwV7M59T8/osURr7r6rN5b9ITAG01PDle1iWUuKupv8+AnPADqfVSn030nWAKjxiQGS1IrYyA4JVzvDzLcy/zraFpXDuImlLo87KAeaVT63MuN+GsfxZZfgt+RMt9/UK+9oyNYY412ctkp//h5jZ0uwCuv7b1EvWLIcUBJnsCF4cfm0TURkIDEKm2CdZVY8rtj/WbONRWr5rwr7YrzdxRmFM/9kAfmWE4/fxV3oUFZVfaM1FRN8JxvV8Y+DADsH3Glx1mxp5oz3YHSU2Nu10qLHABmmTqsag5uBsrNh3wN95ElpHS1j20IXqKlGpwUyzv1oNLgyfoBPCdtu9VJLLHWYBJJUzfXR1x0qcEUTwWn+TKRPFckT0q82I5zf49gjHbVPzP4Bhscp5UP2mthVktvuU89oddcWD0WZ2FXbNv6pOKupkhN2T/zQx3x8zLsMSf/86g9QT+Z0TZhRc2DRXw2MF/4y9q6/Hrf+TF/QlmhCW37VhJlhfSR6f4+nLMI43O15nixgS7gntpOlTaBv6ALxElF2jpEX8U9nlzXnbXQXWjlGj9HspmjbjSX7cmHviBa6FHoWTLjc/K834yoVzQAOQi3E+0Cx9u2VqESzHfXCp8CE7SM8t/PmJwXsbW7QjbkdvHRzKYIbYorCdSpgJHVnS0OtxLArye7G8X0gACiVTaPQiTw+rkOXEKidL2Zmc5/JbcVunuXu3hdXUPAMVg8EYW7CjyI80URhXgzYtAHEs6O
 kjvGW/4v
 0D4/1aegt82B30/YBz7+vbGhciWmBROOW9CT+kLCR/+z+rOLLt/h4Q6Dk5OeNfexzhqlmBqyXjO/LfeuduLzyiAUm/5NOtcyqxeDwZKUVRzbb4du8SsaC2ymcvdc3Hkf4vp1nvI+ZgFCFua1sJMIb4adk6XDEOy7yqN7Gp0Tf6+7nUEuOXA/HqhdcC9v93O/zlxeGriimFd+oJSLK0U4eA2IZvrsw01ZFymrfVKEwtlYpNRFs6KZNnQNToVZwRL/WMYIFx6m0G5ohktONHBDeu+MEs10v8M+5PDIyQA2EfSUhY8gPNW1BosbEMfqnmcnN4pL+5+TzEhNG9uHMfIxUO+IZ/NkxCHS9LYGyy54pIdTQuVeEKzUJmK1FhLiK/eYcv2kDB2ixob8qfpBv+tzJwE+KFA5IDxX2N+JyDF734ulx1y9WfSdVVVQtd2JqwzFgIOylEj32NdxrEG6h2QFNHJvuZoNTvtjuSbt415ucmf2wwE2JO1/x2igpXaDAFyrYRWHSAcpEbDx+V3zCBdH6X2dPRGWBIIl3RpPPtVPgNg8LwZR4bRB1krQTMO6rE3MUFDpRT4bGT/yIoa0jaYlvhratzXecMsCSuM/P4iB/1U9EOgoNwVBboRQL+1l8UXKoi25SBAiuq3DP4QDPO1Oq+uMcdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 16:49:36 -0800 Andrew Morton wrote:
> Sounds great, thanks!  Please prepare that as a 2-patch series - I like
> to see the selftest separated out.
>
> There's no hurry on this - mm development has fallen asleep so any time
> in January would suit :)

Sounds good, I'll send the 2-patch v4 in January. Happy holidays!

