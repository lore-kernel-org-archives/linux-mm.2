Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B165F606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8mPdeHi
Received: by kanga.kvack.org (Postfix)
	id 8176C6B05B1; Mon, 14 Dec 2026 21:23:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7EF436B05B2; Mon, 14 Dec 2026 21:23:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 705AC6B05B4; Mon, 14 Dec 2026 21:23:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46EC36B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:23:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CBDF71C3B74
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:23:49 +0000 (UTC)
X-FDA: 85544621778.04.A2E01E0
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	by imf27.hostedemail.com (Postfix) with ESMTP id DAA8D40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:23:47 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y8mPdeHi;
	spf=pass (imf27.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.208.173 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797301428;
	b=DyZ+YjsCIgW4QOPGAYES6TzksckHj3HBkincusNtH/5tkofiY9oaBonklWAlpz0b5P+QAy
	ECCrhYBvT7ZSNt2JwHCEC9JCXwSQzXVCzoI4/mj6P13kxW8oGN3JuZWNCWfb0NysbULJJo
	gPoBYR/imUzemmjCmGeY8dXiukqsuhU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797301428;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
	b=nhq5wI/e5dTNt1RjxYLb7c8+MKYXP8lsGT64ab65Ss6n7mJzp3BnCGQCupI/3cJXhL4V3W
	FzDNBvSjHMIqVerN0aA8TL3OqZAnPMEma/TbtCSWLRCic/4o7zrGLDhw6sw2RnSUWa9dfC
	n+8Dm+jz34qTBWNUJQA93W9nDwww0Z8=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y8mPdeHi;
	spf=pass (imf27.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.208.173 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso212061fa.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:23:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301426; cv=none;
        d=google.com; s=arc-20260327;
        b=eCcrmDexbK1Irr1vDxwp5wpF2OB35Fv3bAUJrt0xomZ7ExJLWo7kDw6jgQN+l3T0iM
         BwOtXUAJ+Z28wTVlYm6CS181tPfbeHKsBWkxxOGWQSrIM3ufHnpTS0uH5HYSFbawrZYM
         RaivrH8NQX9Wqdd/zHf+WNjt6q3llC0nQMdoHFr25zk/6/WoVROissmcojN5fNC5zpMK
         J4q09pWq8D/RFI3yAvHbxecxKJfJ13YtdFbg2+nBAY48BJhIWM4+ndqVWPeGyV30CAnn
         ExuKJlzFcNrcZn3p4/RLGmZkmgPn9WPJ0fWDXFMXLJcR6fVaZhV6at9ApPl1LuCCJi+p
         fX3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        fh=evGZ8QcRPKsPvxQ6EuKtC+2RcrkmXAgjEI6Jw9DOlAM=;
        b=jQZa+nEjAWHxX1EvN1aRcEsAY7z+oJQL+N8hmayDNfnc4HUDtggwryxq0lxTZUpP9Z
         xgq1smHRikH7rArrtqZuWUsq2sLr8phqiZNLRsyRp5Lbp0hSAwnkooKzISEEyiwI0c40
         AEll/WypsTtI8pL2my6LBCQOdpp6Y5PJsDmkGPBvy28ZjPCnkZlJMI0Or0usYT6jhHzD
         02od5Ox3FUQAX3AMOTig2L0ZhRGTvLRsBtSmtLcgYRrzTNMV+xnjGMXpeXE4RnDMQUOB
         XbTB3Nxh7fT+Qc7hYszIoh5Olui6tw4tHgrc1Jk0dovWg4iGvjlOQnzrXZcolTzLh/gr
         mxRQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301426; x=1797906226; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=Y8mPdeHia7lbS93vn2jDAjUR6PyAErgdppls19bVMHh167DAvXYBysTXW/RpvwBe59
         3MZThvCArZ0Z1/qqEDe0d3v1sS/66Ri+UM5GQ17d113niQz2fbfwbDP0L9Z0fAz6Bm2p
         GCVEey6fj1YE8kGaFpTCF6yyMSD829ttIsDeGAgLGNUBI7yGmZ53+Tj2cr/lvoLQlOgx
         YgEym/Yf5u0oj7/jsnF1Fy0lENYDCrczcKOPMy2bzFkk/FC4W9ag1BZu1dO/qGCztyWt
         xuXJM+XfjAdw8ZYSJjnN+qVdhuWMjegobX08xS3YV6m41j52ivBtAeqRB/UtXzDZWo3s
         gXnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301426; x=1797906226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=EZPm+Y8Y13CFL07mJ39Uma54VkNYrXhRG8eQf9Np4MAkfcj7CMThzA+QKnPYpAijxb
         9XhCIs/rzvcI83GNXBUpouw7bx8AHtpDPEUw0ChqRRTKgYfGUo13sVmse1A2VDQk2GPJ
         24YAF0mBLQwe5P/OHKljiM/R+qRuI2iY1Z4zyLOUNq9HrUuPLSTdOomG4yUDHTo4wQ2k
         bpDz7XNRK6SkbC3aKqWKArFMkAVX6JNmY076GGoBRXrA7TyB1y9fdpqKdhQysdsV9GE9
         n23gOZhqkH0HtrwmZhmngfYl+/8iOfkrm4aYt0972sdFlbWUvLx8+tjX3/5Ild8Q4uoP
         EgzQ==
X-Forwarded-Encrypted: i=1; AL+hErHYjM8aYkPlmNOXavLe5H4njsGJUlwSecgVHMOzvgFJqpfVtg+wSosEdQ/1g/IOAbHFR2676/atWQ==@kvack.org
X-Gm-Message-State: AB4q+uHRsHvLkkyeO/fcTjxQt0UBkoEEw8JIgi0Kk7LdTwgpkGphLgJO
	iI6wiH4/oS3WmtLSNTlXqsgZ5Dlr5OtbVbOxI9bubF4sAEKxgCYPefskOFZ5mFy3IFf39hgyvxM
	qlxO30c97z4F5bLweQDtOV+i6KnGVFbk=
X-Gm-Gg: AZFdTZe2L3GHZYmLt4f3e9GGe7guzJVYpgPFeedqx9OTrETlLrEcSXO3l2VVc6Z+fg3
	BWnDq5oJ/XUxVrSrk9ZxPD/7h4i9mA29tTIPt4GxbAkZ50JfaGUnxvEM2hi+6vg4l25R0WwDDy2
	mHUKgtpZKxyZhbLewRIXRf/UvK9taj88vMLVwT7BOivl0NqXqcwnLiHoi0KQahhvduRTU3Plm3N
	0RN/PfPHfpaLEjtTNjGrjj2OOWffQbGktbh8BDxZ0iov32DEINSleQZbqvpRdZjVCKUt6zVhXNs
	hxVs217zsDqdqEnXFzbc0bk0z6Sc4qb5UQ6Ed+SzIC8WS6LIAQmgcWr6tUAUNiLSD+UPnRzgl+u
	178McxTNC/z73JCOXhrA1SyvoHRQiiMjqVlWi7GXHXNMvs7VwF+SkMoBOC/UjFZnr6mVQq6zqfp
	ngSphM2RuMvaFR4QN8b7bHRXtkH3ankcp+ElLM41+ei9cu1HAqkmsq9Vfd/JAfX1YD8H/sgKJeq
	VB51DZjhhwBmBwjyMJH+V9h7iS7nk1aQLEuWt55vMWUKkL1XMe+U/yqGBFaPBQeFBsUTkX5
X-Received: by 2002:a05:6512:ba1:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c53ef9ea6cmr284354e87.3.1797301425896; Mon, 14 Dec 2026
 18:23:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
 <FyyLORpcMX9rWTuMA7yLQobeqAQKngY6JJ7kajb2Oz8lo60mvFtdOn86Jn9e0GxT-Eg4ulA0UkLs81L_VyhOEA==@protonmail.internalid>
 <20261210155852.GD1855835@ziepe.ca> <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:23:34 +0100
X-Gm-Features: Aa3M54ozmGFXyGNNvzMBkBYdbxp2OF-n9oUNeH-CY_EI64TmBoqra8Of9XNAwd8
Message-ID: <CANiq72n4ja2UunPrM7z8W7PGozNGHe5=MNWyxNJOoKNu=yoqaw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DAA8D40009
X-Rspam-User:
X-Stat-Signature: 3r1sa8xscc9nmwh4nckwwprjrityfk7i
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797301427-697004
X-HE-Meta: U2FsdGVkX196uypxaiUXRLabQoADG+5+u/yptUGWkehDZ6ATFMqB+5WX+NQwne9v+2n4CRoX7awsFx/h98skYldrhHRAvJ6ab6VSdraNnyOg1QdfFBc4zOCY8fSJcdnSc4pffdMhF/ye/oYUC67WHqYQuoZzc258F19EpyLRwBciw2UxU80ixIAvpxuybpvfwJuy9HQe5i5tNC9Dy6Ud5Tq7Q8A+70q3Mnx/xfVOqvL8Gcgaxk6k0Og2qtomE3XmRTMuTj+0jbCpjCrwI72O3B11pO1ZVl8iu95o25TAkvgH049/l5L4q1+hWbp39mvrw6k6kg727U0CpoM+wICc48XXd04sHUtV/THrb/+af29v8N/EfU45i2MNGj1G3IE5woMx8N5ck2N4hRsPDrCfIDPup50u91/U2N5pDBkT2ffGhOwxXalvGbOi2W9ZDnwpDDnvClFMNeeFQoMAT/ZbuR83Y25j0YlHHZW0ljkCKtfLe80COs1ma15i2VUN1uBtSkeRq8FkhU3YR2jBAMEZLidIv2XxxWUijn4ujFgcxdUeCgZ7ZLmsz0MDO4uimJ4l6n8sX98Z98f+LFdG+iMRCx0GRjTHnLGfD8pIeGuYxDxsxs+l1vkWTq0xb+E4pRgPyle19kyO+XNNgWUclBea6MQxpPdXFk/A0nWKBt42yH0DRSZSX4Nncr0Cb5UxovR38Iq7D6vzX89O8ca2TdMfLhXWraXoqkrvkrD+lbF1dNmiYggPyG7/j0f7Z/FjVb8WQN2XYGuzXRWbk7OeyS5GSyhuyzxjOAYtVWf5rijzqfooAFQ+08sm2ggyOKTYTdb3Zm8dd+TefddQjUtFO8q6oOmxEgD2H99WXAKRZTOBPtuprHNXsZ5nCeTxZYraZzaiYouuOx0l85J4OhpgnEqOyyoKs+Kz6L32z4281RKG5g6Rv0kOtKoii9LxpPbchJmlQ+k84AnHgZ2RRv5doeI
 Cb/hEKIH
 l6y9GzylHJSQspe9mTd3uvGDY2SpQ7ysTYSOlT+hTc0uFOTBMQbRbWrkTE5UqlNfL60NBdHrvyk41hSBfEXOzDZcWpogw0QA9ACuNzlqLll2nt3NY90rEubSpGjilzckXAI525arghEa8QKH1XcEiHBY5HJ4TEpQxccPSsoWT424midhEPHNq9D7vnTTT6iIEdBJZtLEv4XwLXgP1m6lRkxjLhBBgI7KKvrT3nhxaY7zheh9NSUnyNMEIHVuiGN1Zzzj1Q80wy69Der2Lu9/2XxhTcIr3SN9KAMOE/8STwpiDZUZ7oRMOqeTs5g36AegWqqdyfyINGFrKuDIzS5Xcirb3azoFGQXfkyWtaPzwgEUUuMm9nSBUAimYg9Gc113vfGTM0I5IrgwnS8xr49wBl29B5hTyFC5FT/qh0oh/tgM8ACZEf5jx0Ny/ri2caIUu7d+cDsPkFa19fxCjVi1w5k7YDV+fay5/V+HZP/dP9i27RxKmYmWJofpNatpER9OqmzfInPOKgMfiYY/7DwLftAlF+fDIcco5mDLiQt8pUUbKEg/CCuVd5ajWM02eerCz8gPVreeAyiG+4Rnv7ciDRu1PIKZ1GYLzlWs7AQZL9Jq/BCGe1afm6Nse9zfcA92N3w2RHnQti64iZ7Pfg7u24PRsE7Iak3VkSLiGZzVS+83LfEnsySQ2GzXt+mO88w3zJAKS9HcDk5Kb5tY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:25=E2=80=AFPM Andreas Hindborg <a.hindborg@kerne=
l.org> wrote:
>
> I agree with the naming. We probably should rename the types in this PR
> from XArray to RXArray to avoid confusion.

Alright, so I am understanding this as happening in a future cycle,
and that overall we are all OK with having this added to experiment
with it.

I will pick it up.

Cheers,
Miguel

