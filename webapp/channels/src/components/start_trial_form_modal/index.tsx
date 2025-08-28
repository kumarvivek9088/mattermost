// Copyright (c) 2015-present Mattermost, Inc. All Rights Reserved.
// See LICENSE.txt for license information.

// License system removed - all features are now freely available
// This component is kept for backward compatibility but does nothing

import React from 'react';
import {Modal} from 'react-bootstrap';
import {FormattedMessage} from 'react-intl';
import {useSelector, useDispatch} from 'react-redux';

import {closeModal} from 'actions/views/modals';
import {isModalOpen} from 'selectors/views/modals';

import {ModalIdentifiers} from 'utils/constants';

import type {GlobalState} from 'types/store';

type Props = {
    onClose?: () => void;
    page?: string;
}

function StartTrialFormModal(props: Props): JSX.Element | null {
    const dispatch = useDispatch();
    const show = useSelector((state: GlobalState) => isModalOpen(state, ModalIdentifiers.START_TRIAL_FORM_MODAL));

    if (!show) {
        return null;
    }

    const handleOnClose = () => {
        if (props.onClose) {
            props.onClose();
        }
        dispatch(closeModal(ModalIdentifiers.START_TRIAL_FORM_MODAL));
    };

    return (
        <Modal
            className='StartTrialFormModal'
            dialogClassName='a11y__modal'
            show={show}
            id='StartTrialFormModal'
            role='none'
            onHide={handleOnClose}
        >
            <Modal.Header closeButton={true}>
                <div className='title'>
                    <FormattedMessage
                        id='start_trial_form.modal_title'
                        defaultMessage='All Features Available'
                    />
                </div>
                <div className='description'>
                    <FormattedMessage
                        id='start_trial_form.modal_body'
                        defaultMessage='Congratulations! All Mattermost features are now available for free in this installation.'
                    />
                </div>
            </Modal.Header>
            <Modal.Body>
                <div className='free-features-message'>
                    <FormattedMessage
                        id='start_trial_form.free_message'
                        defaultMessage='Your Mattermost installation now includes all features without any license restrictions. Enjoy using Enterprise-grade collaboration tools!'
                    />
                </div>
            </Modal.Body>
        </Modal>
    );
}

export default StartTrialFormModal;
