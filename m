Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8E58606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbMqQuQi
Received: by kanga.kvack.org (Postfix)
	id D68336B05C2; Tue,  8 Dec 2026 01:14:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D184A6B05C4; Tue,  8 Dec 2026 01:14:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE13F6B05C5; Tue,  8 Dec 2026 01:14:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5098C6B05C2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:14:08 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 48047120B95
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:14:07 +0000 (UTC)
X-FDA: 85519800534.15.B37AFE1
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	by imf01.hostedemail.com (Postfix) with ESMTP id 546B64000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:14:05 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GbMqQuQi;
	spf=pass (imf01.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.48 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796710445;
	b=OsjXmQS0o0i/lqYGdLGjU56xPnQYEYYJnP84lm6nbju0235B2MfjmSrUBDjDG3u1Gba91c
	jtWC2boNyZtBLNQv3MQRwMZkhr1rIBYlSpZIWmND6Dbhm7gEx6Ek9KCeyaxTAIwlEFbRX+
	XSDr5uxm7Zgs51+JcdDl+byKpG12080=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
	b=r6Da8vEwgEJZnByp/h78HNA6EWTI72GE6R5yuASvUl9rQObw4rajGROxphPph0c3twg3k/
	3tKuZPj3cErm1y0O1bp09o1L6Atf0AmOXBcf8RvPj9jWy/1dj99aN1+jxGd/sOuMZy5aRX
	heRWM8NkqGR73cF9KevNOsCSHFw8BUU=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GbMqQuQi;
	spf=pass (imf01.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.48 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c00c727a26so282109e87.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710444; cv=none;
        d=google.com; s=arc-20260327;
        b=rf2M7NwWCp5Y3ADy4xrkpZRpiOAe1cD29HFDTsWZ4r7IuVvK3vVCCyHjtKLTUuDe02
         WdDKvgbLiAqE+qn1uW8lcsIIs8PUw3zIX1Q+Ym8ot8iuobj428soRWUYsZjrqq0xMnjG
         if2twCR4zobJPPmAVrpYDmouCjwWry76qtDNkan2Xw0px60JE5gjk55spdTndxwX24Oq
         ovx6xuKNMLsidDL9zcMko/K2uJ3uAL2VKQw1qSQu4Xsr3HCybvqS5m+id7Q+2EOL1NxB
         YUdldcH6uFwn0Gn10i7NUz3JFWUZdoDPOjNO/Esi0g0gHYcCGq7DTvGdAWuWRyddYuSu
         xtpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        fh=UCuBk2hTwgcS4EPc5lFvVdKh9BszX0DSkeocgJ/uPjU=;
        b=h4C/J5Nw1/Bf1NzNSKAPs/LEYA1NEmFSnX1XJ3qikFegUEe4EgqvehH1fsWh1zhCNG
         z7kPsa9XF3xkUycRmH9thdsBZzItFOzG7E/NVYCbhQXOuQYdWchoOgqf7ik86GmlVtbF
         +H+FjCN+KDSdQdVG5iziTRcaq/KC/4AqfiRH9lK1kj4kzptjFnEgDEwjrEw+6vhZPeCc
         Tz6DTZF4QJF2sFIk7zuntJNRekA9DRBMLfbRtHYvvcdDcR57Bq9VlZEJVIvAhJgN+OME
         NB1kIKH0bqIwithtuRDS1rFcT1jEn0GTOEIFX2lfIIMGL76ogKj11VQmewp/tAkWfiWd
         r6iw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710444; x=1797315244; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        b=GbMqQuQiC5tHZGdEn/saK/cRfhftMvhCuX2yJJJv3TH5PXZxR2CHtAci4o66bBF0N8
         C3VY9WvLPfzoFGK2+mRkm68frQmTFTDU/sV4wrC6VSEPvQ3E3cOo3KyNN+UiPd0gT0GQ
         rI8vsUgO5zyhrtJO2P+qfwzMJlgMe1dEB9rB+djXBKWVDpMN53UGMCwW1QBFEVuQ9I6o
         CsuStoCPMdOtuEczJmkx2K8xkXk8HazNoYzgG9Hr4+7kyrMOMx1tvKNH0iNwvagybZEf
         yZd0xwhNiOIr5FCAenpwxQK1NsmZLxMsMijWVVqWpMhXiFYlBWyzWlkc1rt1sdA3RPCi
         Vkbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710444; x=1797315244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        b=FotHPoZehInWHp0EQpVbrh10tYttEjaEZOBggxCTNZX3ynd/OZNNcl+ljfTt0uGzje
         iiYOnGgou8vRlXFoqk4kBeWndt0xFpNVR9lSFUn82wCfDOB5BOXNjl9Qfj6ms65vi20g
         Hh+dEX++Wf7GORf5EMk/A0UggYarKxzJ3rQAVm3qVqJZOK/EJjhtvnDR2rhdTUKM2ItS
         T5qwW954ZRU9gZ0NAIZqqJazT49fXxyPyQsDWSSKWeWN4sBkJAeInZPYYaEzMv6r7SIY
         j3MRXd2BPfBUfg0p9NHTRUVwvr64LJ1Ikwi7gA7Us1RMCKoAo/W3uu0BUKskMv0AED/7
         KNPw==
X-Forwarded-Encrypted: i=1; AL+hErHfrSrH99RcTVeLa81a094j9FaSC84rTsVpagoTr+AVB2AUA2ZJnsCaY+2oLKKVK1g+/UcI2peH5w==@kvack.org
X-Gm-Message-State: AB4q+uGqoPEEqbwWmzMDOSvOumYRo63osnEajwIY9cJZA6MSW5sTBPGE
	vqZrZUW4MFy8fehFu2Rh+/Q4ijQuvmyNl2T3xVDws3MdKIiOg9WwzNee6fujkCmorVrkaafvHF3
	4GMC+9lqeGnn1snM7YYN6fNj/q4R6NaY=
X-Gm-Gg: AZFdTZdTyHZJCEto8rrZBMDo02rVtg2qWWGklCdO/RngBNrWokJRPhSJ3HbRY0R/UXs
	2ADBog7z0bn9QGvKqyugmnKrHt7LBl3niDMLP9ObqCRjxyL8OmgK1AdngXA52n7rmVKf3ad5hBV
	w5GUQ/7fc7S+nBqseZemw9HhMXCdeVu0DMd3O/UGUE43j/Th5CJam6knuHiQwp3HbC/aM0ZI+vS
	L9zm2KVJn+OF/qGtx+WZHhhlz/7R6lISHw5UnhOaWgOQiQPwlm2Ugk6Q0s6J6kOCRQtPRyODkf5
	2E+RExr1YQF7Qqpf6srYfWD9OKT4jSprw6ldxT4+Z29KMHFjo06AO3T3grnf54BzYmGii1ygLps
	d/Itk+JjHNwAKAY8+Wko8ztJ6U/md3OLypcjHCZY=
X-Received: by 2002:a05:651c:e0d1:20b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3b03bf2e29emr1499741fa.0.1796710443584; Mon, 07 Dec 2026
 22:14:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com> <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
In-Reply-To: <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 8 Dec 2026 14:13:52 +0800
X-Gm-Features: Aa3M54qK0lq8xFhgvyLfhMidocHfkZ9ftKOEg1PbXKysCoBe4qsbihcQ9t8hCyg
Message-ID: <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Suren Baghdasaryan <surenb@google.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 546B64000A
X-Stat-Signature: weogj98m3sycxhce3yjgqmxbtxj799cb
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796710445-108400
X-HE-Meta: U2FsdGVkX199SSZQpKD/2IEx6IQ23rgfa1UUBxZjFM5+8wSo08E3jNsc72bBvJCxUbhU2N9bnVzO87jbHVaaBmsnpJ0w4SZ0pLzFudJomZMTvus103Y27oAs9a9HUUGEWnhV8cY9Lng7Icxn1qBKFkOI8+Xt6k/CAMBwJz8yJ6iWwmXtyfFBfrT/XCjr+3+liF8AO/awgcp9e4LxGh8KUEM4RPRkEUL+cq4KBWaYuao5ZvkGQtzbyg1CU3rJtj5DtY4I6A/bubu74fV+18CIBtXHGN/h9Mli9ybxRAN2idNBj1rU+QRdv3SkPW5StkRFqvu++bdE/P6p2CIpr8MY6a+OM59m6swX9OYzuxiARrrxAwLIXJYeoxO3fltx3KUxo2iT5AiFyN7InMzNd1aBPQZ0M4maGD+qkGOQHNJqOCiGpcG9kzXlgg+CY7K9ImP8QJDmCvN41mNuDlwXZ6+LCQHzoAu8chKoAq4X4YfVHMnAd62VHXYWdkevf70AgTlSCC3Kd5EoNfRAgK7gG0k2z/sQiOOmN4OeFrF+xnDxfg56MlrDtFTQRdwOAY41Fl6pYsQecJtOdLrccTaJZYZJA8CACtHCeFpeb/cOeqKHok6ii7c288nC76RmmpxPXwn1yutxCXmXOmmWQS6GHe1g2rHch5KUu4AO7e22E8eVa5Rdf0zQlZocOFmidgMNbZDHJo5KGObh82kAZagsdR2B8kepmeRk7GxcHcEjYyzkssKY4U+3+Vhm2T3crn4SfXnvROpzEwf4dtL/XcPzIUZwaYcsm5DkPGjtdnpmtvLu0KcGVjOWQxjm/Bc5fiIQgmvMM31DeaQq1s6qzq/1wfKFW0i9o694bBQBfyV8K2c57/JhWvhe/vrUJDVtHHAh3IKiMLqspFZFdc3ymnmICTBIaFHVAbeMJSjosiJeyL+w2ARefbsCOz2dmrfUqyPshOmGvZVanYp+6xMqL0NElem
 7uEs9Fy7
 kxV/R0hCn42ogys7hAlB6EOwyw9Wv0mSFiEXIyIepiL5md3V9aCih2ZRf5Cowcvextd4Fb7RSihDvuJZl2se0hvIupfAPG/H64Q9+pRRUxcmiPczyrSUkokKpjrPbZWTro+vM0Efdq4Qoj6QNNT6ou65ApXfJTMgGCqVarhAIhxRNqaCU5wn2E3OLiLA9T+wLK8wr9YTYOvnMKZZHMf3KRxtXJKt/lzfa5Nu2uRBl42YYtC8x19emQeNyJXm3XymrRH9xlaYvuz4yR+FvYJyxljGHM+jRVE//PyFzer7tUQLXF5UKEX0Hft/m6lZiLXFU8AgxkfUQLqlfnynD6v3ucSYX//nW5uRDY2R/Nq+eatLM3n1ykpQmmARNS7qGLNcNE+oKWGJsDUk9uV5SZ4Kl0cbd49yLXG5yTzMqLgH/Gx8m15IcuHVt5/+sVYPs/kIUJwq7e8Qpz5pkPcAVBzz16dMkWjxRzX90IVOlUdlUyT0kq7grscK2QCVDwomwUwN2JVOsyUwlThB0Uq8EEz7hhSUMsh5r3EHoHZDLeFJy51kFI3SGuvo8yhvK1gEEiKk9JgjaVTMKdt1p9WnIzz0Bfxsb1XdTE/fSb37RjM9qIIxbkPyjiu+GxzIpPXl3fHsEQi8mQxkon0uwu8Azq6TyQ8/H2y0x29FyBFe+0CJa6JZSo1ejr24O7aG/d45PyK6V/15aKeXJMKbNB0AT9o5lJ922CMNNc+ULuJ8Zhtf/EfYKDQI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> Hi Chuanhua,
> This is very much in line with my planned refactoring but there are a
> couple of changes I want to get in first, which I think should make
> these later changes cleaner. I started the refactoring over the
> weekend and I think they've come out quite nicely. Let me clean them
> up this week and I'll post the first version either late this week or
> early next week. It will include try_lock_next_vma() function which I
> think you will be able to use as is.

Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
for your series, and I'm happy to review and test it :)

--=20
Thanks,
Chuanhua

