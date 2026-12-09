Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30CEA606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=syRoHry2
Received: by kanga.kvack.org (Postfix)
	id 519806B05BC; Wed,  9 Dec 2026 18:32:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F14E6B05BD; Wed,  9 Dec 2026 18:32:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42EBA6B05BE; Wed,  9 Dec 2026 18:32:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 220B96B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:32:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A2DC21605D6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:32:09 +0000 (UTC)
X-FDA: 85526045178.20.4A1036E
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf07.hostedemail.com (Postfix) with ESMTP id 86FFA40013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:32:07 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=syRoHry2;
	dmarc=pass (policy=none) header.from=kernel.dk;
	spf=pass (imf07.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.178 as permitted sender) smtp.mailfrom=axboe@kernel.dk
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796859127;
	b=pund3Zjp4BaYlRTcUA9Czo6yT7WF1QGf4jBYigkAEDQ5HID+2GH+YJ2LxYXBC5XqtQTibK
	gwgcDTt9i3WDxytG4sXdJw1VsprnX0nBuAO+SrCeQi6pa/F7JRd7Et4q2qRWC3y20KAITa
	WGlERhjdApfIxmUZ20uh8Re8kWThJbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796859127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=om382mcPFPyh+W5V6gqm9pb08pEw9Pq2HY9m7wWgeBM=;
	b=0fRMtLznX7Pm+FDs/szLwh5b7kHEQatIjcXLGDGtFmoiFEjRK6a9A1Zo6HBqPASk+FPNGE
	p3/BVxQLD9NkzmggSkAkHTycIP4249TVmjR56u8NnREqAPNzXTAcROrRN8DtGq8QECSRFI
	guMcOJhWmF4N0A+eK9IkaeZBL3HnsXU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=syRoHry2;
	dmarc=pass (policy=none) header.from=kernel.dk;
	spf=pass (imf07.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.178 as permitted sender) smtp.mailfrom=axboe@kernel.dk
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so2340686eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796859126; x=1797463926; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=om382mcPFPyh+W5V6gqm9pb08pEw9Pq2HY9m7wWgeBM=;
        b=syRoHry2uOKdKdr9F80IoIbwcZWmdVJUUXYoymlFDmvh2RPlTIYtMymmNtv1ksvHP+
         NSeKCSAY1efh1tszpWZfx/xP4NIAO4CqNdHHr9fcbWV3NIjRkIrsyROo/81UC6+oYvs2
         dKPmaFBIWYo/s2nv6Bg/RljYvW4lrVEnYf05Azq2W6xEGPSYKHrmc3mvir7h47RNevVF
         JErHXsYBu3UQSyPDAwLlQvKw0n+lZUVS8UIryHYTTYaVmJ5cCfdoYZ726XvQFfC0Lpst
         DWKxX+OVP/8K1ZibxoR30Sz3iW0k5xZsBcU2YXQOR/3M3i6Gml6u4E/exb/IzaRuPBPr
         qArQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859126; x=1797463926;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=om382mcPFPyh+W5V6gqm9pb08pEw9Pq2HY9m7wWgeBM=;
        b=K3hdmSYx65e6urLTgrLnHQMdH6hNIEO4IrDoumUPmdYiTtUf7WcQwULatiGcEUaBa3
         4OgWnIiRMmobBfLKbRo1KUpS1kAPrDFkAsQIfzXvvtSP44P8QTH7yTgC6L+0wJ5dPSKE
         t03+AGl0NoMPOlYaM+HIOZ7PRMKGXgYENC3CATAm0mv+EneR8ygmt/vQ9Xs/jkP9jZ14
         +R1joPAk7B4CYs1KKgsTH4UJ5T4bJ3gBU2GzMAZad67XlfcqMZkopXzSlIoZBrFOmWKx
         nOG8GYQfByyvssFn3rpUfAsYSKfoxbFm7SmLILdpjsDEGdfGHwgKWfNCQUgeFmkZ0weq
         vmEQ==
X-Gm-Message-State: AB4q+uEA5ig3pbWutS3g6miOqj1b1Ib68g7a/BF7w/sk/7+rdKWM8Yoc
	WOD9jRM5l+PYIVhVDz8Kl8nrcmGFHItEhdGbpuSdLeD7YrCaC88LNFfqwk51AWyZi+8=
X-Gm-Gg: AZFdTZcoxqSLVpV1dF8F2PaKfh2gvbiblYn86zw1eMhraBnLCSQubwgPctWBL7N4G9r
	Ll/4ddohS1R1EtNeRMy8FrBYoToXY4fzUY0GwooNpkN6QWlZWPJ0U3zKbEf4U2H9i8h6x2PQJP1
	YDLrk4MTbj5Hi1xGNrIgl9pJ1RfkQOg2cPVWkmXEszn58jnhSaQUVVSRnJDudQ0at6QCBLOzEft
	jRMlTNjmVv8NzeOG/sr5aHnwChxSnKy57dBryQFoym+ju4KYmJlPavSCOjMiG/jnW3PR4nV6dNl
	xMSirhDdU4sk6ISDxlV7fEqHBEcUh81lcM6Y5ITiSoNVv0Q+MuL5MPdSh5mT6O79i2rdNjuN0Kd
	tlLeOQfU9mj0aQ34T/Fe+9JoahV7400d9R1+L7SyMjYn9FNl0ccTNIJbYhEKesbsTLhOhvVg8Y0
	NDd7oMEeMT02W18Pufn3Uf0eVEWFy1afNwRucZIjw/AOluGzI9jyNTfMTs5Sl9FgWbyM36Khndy
	v9xkSCRTA5zxpZBoiXn5EJDxGaZPVowYjBXssar0U6AjukS+HWF+u4tb0AgrtlTNgZRRRGBEUfG
	amOfodbt/GY1rfPMQl9sIU6APLopvWBQOzpWLxc8c5Dt57xbbCFjkAO+kGRfklQDar0r4qQGSy9
	wtHEVHPvD9DpK5Uf15OnvrZf9yongJ22Gz6i2GuYaprl05FKavp+G3H5Ub6R8/9ewEUBx
X-Received: by 2002:a05:7300:4718:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389bc5926f0mr4326741eec.20.1796859126051;
        Wed, 09 Dec 2026 15:32:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm11207930eec.24.2026.12.09.15.32.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:32:05 -0800 (PST)
Message-ID: <7d171dbd-61ec-448e-b83a-46a323e83aa9@kernel.dk>
Date: Wed, 9 Dec 2026 16:32:04 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] printk: Convert /dev/kmsg read to read_iter
From: Jens Axboe <axboe@kernel.dk>
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, Steven Rostedt
 <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
 <sashiko-outbox-259533@kernel.org>
 <5af87881-ba04-4711-be8b-a206e4a3d7c3@kernel.dk>
Content-Language: en-US
In-Reply-To: <5af87881-ba04-4711-be8b-a206e4a3d7c3@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9csmrt6xqrzb9mthidipe6bmqsg5arsw
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 86FFA40013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796859127-55966
X-HE-Meta: U2FsdGVkX18xZVocOvw40sZ6cQbxYPCbTv9G05m6KNfqaG80TK3//55P7fFHgFRMGpwiqSR/AY/l3dKd5/G5nYBoLprc+RAZJZaVZyKTOaM1XFfn8C/bgywIL9i6sRtUnUyh3/VCEyPK9CxzHqvcx+a4tM+gZq8INdPUbtV16GFbQp+M6tGUtriV7mhLMLkARSNcNrFIxcXSZx0Noa2u9E8jkh0d/JwE01kTLuz2v+wsOYPrpaIzW7CYL85doBNZFuPiSUOgw/HQ2nrTyyQENZeFsO9nUJxp06qsPWEQycnaod2fqbu2xBSS7R+vgVydEmvxVyffNa2n6C8C4EpOe07oMGTLpEF+LLRqGfGQ4RVrz2ujZ712vJhyqnOp6afIyKus7TU2K1AOeqyf/U1/TH4Z0dQ8MC6Q0UAIFfXFmqmZw6ya7gD5ujQowTgnmEMlmvVc5s4wmJI5isuaZOq1ZLnN8u+UIqWX9rKUrCY05Vq4ruiG0s7K/meCmL+5rxDrg8IgUdr9qJ4Dx0lZUmiTZTdB4qvKZH+nY3jGbeKo2/VCIe0LcUWrdl9AXEIKSKPjykF4gtMfJWmCb3MTfBKTS3c+GPomEUeLLJNKuX0ojWEwQjZvDsp2QnC3BMS8FYuYqNWEAkn0ARcuoDk43wOa4lpc6exVzn+iAq+DqELCI2/v5RI19psWV7BlFeTXVwcx8vvrNgjvWc6C796CvYBeQWSMdx9HOlMrtJvABgxtt/XbqyKxGQ71RqxnsoKJEMoSlivfKzwp9t4QZEEb2yyLMY1iuscoFoRb6/hrP/zGtOajfOUGQQoLcWnnaYVY/JWm5+YFLj9jxGsggqVSEV0J2DK10UqoNI+VJ8CwCRSnM45mOV+uM4rKF+XDdDQrUWWuf/G3piwa6Bhu94MHc8yxDAikq/cacRvg5pznPKOxcHETprK70BaUHxpqf0GBSU2v/jkltXyamdOLqbhqXws
 mZ5EcCcx
 6gngN6tfUzwxfsQDeW7vPXbKIAG9BnVlX5iLQ82Vdknn0eLFTvsIGPwZTa+JVbmbEycDjVON6MDgjVwfsN2Pn72GOFVwjuHkDkUcUwrsdi3N9OjAN7YF0JNCm1aUTbD3V8uL43yoWPZLKmRZ1njDjRPfASrCMsqLi38uSIVdOssajf7MEaKYIpVInIKz1yGeZ73TUSM7u0t3HCe79uQHvgIBAt/E5CGLnQnnclDAGxYmkQfTUjGDISYx0Bys0srPzNHC01ASFC/n/ucr/qpsVWVQBkM5mA4VBoN7mmWwUkSvS9l9R/xe5NQ4Pnpmd0TGVLkXsUWXHGtYSYdHavgZeDWTjNrfaCF7WFKJ5EgsUxrwXSC6PHiJT1qovFy5/l/epi77JO8FIcVyS/whQOTqsfa0YW2/zwwJUqGchH3mO19ce2QpjBwuKoXObGTUfKzmH9uo34Mb9ofuY/sAUqfC9g6TcBzqjc+l6MP/XqFLpoBVmptvvLrDdGG8SNz0jQ8JAzIACMmYIcmPg8dyTwcafy/XL6g3P1b69MM4HkkdldtQIMcumLu4CgJKvnaGhQq5/opdt8PlvCqG3FBb4CChA2B18lF2a8fvIFANN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 4:12 PM, Jens Axboe wrote:
> On 12/9/26 12:44 PM, sashiko-bot@kernel.org wrote:
>> [Severity: High]
>> Can calling wake_up_interruptible(&log_wait) synchronously from
>> devkmsg_unlock() allow a local user to trigger a global wakeup storm on
>> log_wait?
> 
> Yeah I'll kill this wakeup instead, and then the exclusive waiter and
> poll mismatch. Since this lock is only held for format and a basic copy,
> there's no reason to trylock it at all.

...except the copy is to userspace, which can of course fault. I'll kill
the wakeup for the next version. I'll sort it for the next version.

-- 
Jens Axboe

